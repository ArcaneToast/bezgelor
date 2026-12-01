// Holotable: pan and zoom of an instance map (docs/design/holotable.md). The map and its markers
// are rendered by the server; this only moves the stage they sit on. Wheel or pinch zooms about the
// pointer, dragging moves, "Reset view" and a change of level start over. The zoom is given to CSS as
// --ht-inverse so markers keep their size on screen.

const MAX_ZOOM = 12
const DRAG_START = 4 // pixels a pointer moves before it counts as a drag, not a click

export const Holotable = {
  mounted() {
    this.level = this.el.dataset.level
    this.view = {zoom: 1, x: 0, y: 0}
    this.pointers = new Map()
    this.dragged = false

    this.el.addEventListener("wheel", (event) => {
      event.preventDefault()
      this.zoomAt(this.point(event), Math.exp(-event.deltaY * 0.0015))
    }, {passive: false})

    this.el.addEventListener("pointerdown", (event) => {
      if (event.target.closest("[data-ht-reset]")) return
      if (this.pointers.size === 0) this.dragged = false
      this.pointers.set(event.pointerId, {...this.point(event), start: this.point(event)})
    })

    this.el.addEventListener("pointermove", (event) => {
      const held = this.pointers.get(event.pointerId)
      if (!held) return
      const now = this.point(event)
      const moved = Math.hypot(now.x - held.start.x, now.y - held.start.y)
      if (!this.dragged && moved < DRAG_START && this.pointers.size === 1) return
      // Captured only once it is a drag: capturing at pointerdown would take the click from a marker.
      if (!this.el.hasPointerCapture(event.pointerId)) this.el.setPointerCapture(event.pointerId)
      this.dragged = true

      const other = [...this.pointers.entries()].find(([id]) => id !== event.pointerId)
      if (other) {
        const [, pivot] = other
        const before = Math.hypot(held.x - pivot.x, held.y - pivot.y)
        const after = Math.hypot(now.x - pivot.x, now.y - pivot.y)
        if (before > 0) this.zoomAt(pivot, after / before)
      } else {
        this.view.x += now.x - held.x
        this.view.y += now.y - held.y
        this.apply()
      }
      this.pointers.set(event.pointerId, {...now, start: held.start})
    })

    const release = (event) => this.pointers.delete(event.pointerId)
    this.el.addEventListener("pointerup", release)
    this.el.addEventListener("pointercancel", release)

    // A drag that ends over a marker must not select it.
    this.el.addEventListener("click", (event) => {
      if (event.target.closest("[data-ht-reset]")) {
        this.reset()
      } else if (this.dragged) {
        event.preventDefault()
        event.stopPropagation()
        this.dragged = false
      }
    }, true)

    this.resize = new ResizeObserver(() => this.apply())
    this.resize.observe(this.el)
    this.apply()
  },

  // The server's patch rewrites the element, which drops the style set here.
  updated() {
    if (this.el.dataset.level !== this.level) {
      this.level = this.el.dataset.level
      this.view = {zoom: 1, x: 0, y: 0}
    }
    this.apply()
  },

  destroyed() {
    if (this.resize) this.resize.disconnect()
  },

  point(event) {
    const box = this.el.getBoundingClientRect()
    return {x: event.clientX - box.left, y: event.clientY - box.top}
  },

  zoomAt(point, factor) {
    const zoom = Math.min(MAX_ZOOM, Math.max(1, this.view.zoom * factor))
    const ratio = zoom / this.view.zoom
    this.view.x = point.x - (point.x - this.view.x) * ratio
    this.view.y = point.y - (point.y - this.view.y) * ratio
    this.view.zoom = zoom
    this.apply()
  },

  reset() {
    this.view = {zoom: 1, x: 0, y: 0}
    this.apply()
  },

  apply() {
    const stage = this.el.querySelector("[data-ht-stage]")
    if (!stage) return
    // The map may be moved until its edge is a quarter of the frame in, never out of sight.
    const size = this.el.clientWidth
    const clamp = (value) => Math.min(size / 4, Math.max(size * (0.75 - this.view.zoom), value))
    this.view.x = clamp(this.view.x)
    this.view.y = clamp(this.view.y)
    stage.style.transform = `translate(${this.view.x}px, ${this.view.y}px) scale(${this.view.zoom})`
    stage.style.setProperty("--ht-inverse", String(1 / this.view.zoom))
  },
}
