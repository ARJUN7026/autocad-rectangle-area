;; Rectangle area, perimeter, and outline from two opposite corners.
(defun c:RECTCALC (/ p1 p2 w h area perim)
  (setq p1 (getpoint "\nFirst rectangle corner: "))
  (if p1 (progn
    (setq p2 (getcorner p1 "\nOpposite corner: "))
    (if p2 (progn
      (setq w (abs (- (car p2) (car p1))) h (abs (- (cadr p2) (cadr p1))))
      (setq area (* w h) perim (* 2.0 (+ w h)))
      (princ (strcat "\nWidth=" (rtos w 2 3) " Height=" (rtos h 2 3)
        " Area=" (rtos area 2 3) " Perimeter=" (rtos perim 2 3)))
      (command "_.RECTANG" p1 p2)
    ))
  )) (princ))
(princ "\nLoaded RECTCALC. Type RECTCALC to calculate and draw.") (princ)
