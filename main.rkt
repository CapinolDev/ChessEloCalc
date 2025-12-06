#lang racket
(define RC 15)
(define (expectedRes ratingA ratingB)
  (/ 1 (+ 1 (expt 10 ( / (- ratingB ratingA) 400) )))

  )
 (define (newElo player1Elo player2Elo Coefficient score)
   (+(* Coefficient (- score (expectedRes player1Elo player2Elo))) player1Elo)
   )