; -*-scheme-*-
(define (script-fu-guide-prot image drawable)
    (let* (
        (width (car (gimp-image-width image)))
        (height (car (gimp-image-height image)))
        (points (make-vector 4))
        (brs (car (gimp-brush-new "TQ84 Brush")))
        )

    ; horizontal lines
    (gimp-context-set-foreground '(255 000 000))
    (gimp-context-set-brush brs)
    (gimp-context-set-brush-size 4)
    (gimp-context-set-brush-hardness 0.5)
    (vector-set! points 0 0)
    (vector-set! points 1 (/ height 3))
    (vector-set! points 2 width)
    (vector-set! points 3 (/ height 3))
    (gimp-paintbrush-default drawable 4 points)
    (vector-set! points 0 0)
    (vector-set! points 1 (* height (/ 2 3)))
    (vector-set! points 2 width)
    (vector-set! points 3 (* height (/ 2 3)))
    (gimp-paintbrush-default drawable 4 points)
    ; vertical lines
    (vector-set! points 0 (/ width 3))
    (vector-set! points 1 0)
    (vector-set! points 2 (/ width 3))
    (vector-set! points 3 height)
    (gimp-paintbrush-default drawable 4 points)
    (vector-set! points 0 (* width (/ 2 3)))
    (vector-set! points 1 0)
    (vector-set! points 2 (* width (/ 2 3)))
    (vector-set! points 3 height)
    (gimp-paintbrush-default drawable 4 points)
    (gimp-displays-flush)
    (gimp-brush-delete brs)
  )
)

(script-fu-register "script-fu-guide-prot"
  "New Guides Permanent _Thirds"
  "Draws Rule of Thirds lines"
  "Thomas Pflueger"
  "Thomas Pflueger, 2025"
  "November 2025"
  ""
  SF-IMAGE      "Input Image"      0
  SF-DRAWABLE   "Input Drawable"   0
)

(script-fu-menu-register "script-fu-guide-prot"
                         "<Image>/Image/Guides")
