\version "2.24.0"

\header {
  title = "Lugia's Song"
  subtitle = "Mélodie + Contre-chant / Harmonie (Ocarina)"
  instrument = "C Alto Ocarina"
}

% Mélodie principale (transposée en Fa mineur)
melodie = \relative c' {
  \clef treble
  \time 4/4
  \key f \minor

  % Mesures 1 - 4
  f4 aes g ees |
  f4 c2. |
  f4 aes g4. c,8 |
  f8 aes c2. |

  % Mesures 5 - 8
  aes'4 g ees c8. des32 ees |
  des4 aes2. |
  f4 des' c f, |
  aes8. bes32 aes f2. |

  % Mesures 9 - 12
  f4 aes g ees |
  f4 c2. |
  f4 aes g ees' |
  \tuplet 3/2 { ees8 c bes } c2. |

  % Mesures 13 - 16
  ees4 des8. ees16 aes,4 c8. des32 ees |
  des8 f, f2. |
  f4 des' c f, |
  aes16 bes32 aes g16 f~ f2. |
}

% Deuxième voix / contre-chant harmonique (tierces, sixtes et notes pédales)
harmonie = \relative c' {
  \clef treble
  \time 4/4
  \key f \minor

  % Mesures 1 - 4
  c4 ees d bes |
  c4 aes2. |
  c4 ees d4. aes8 |
  c8 ees aes2. |

  % Mesures 5 - 8
  ees'4 d bes g8. aes32 bes |
  aes4 f2. |
  c4 aes' g c, |
  ees8. f32 ees c2. |

  % Mesures 9 - 12
  c4 ees d bes |
  c4 aes2. |
  c4 ees d bes' |
  \tuplet 3/2 { bes8 g f } g2. |

  % Mesures 13 - 16
  bes4 aes8. bes16 f4 aes8. bes32 c |
  bes8 des, des2. |
  c4 aes' g c, |
  ees16 f32 ees d16 c~ c2. |
}

% Grille d'accords indicative au-dessus de la portée
accords = \chordmode {
  \key f \minor
  f1:m | f1:m | f1:m | f2:m c:7 |
  f1:m | des1 | bes1:m | f1:m |
  f1:m | f1:m | f1:m | g2:dim7 c:7 |
  bes1:m | des1 | bes1:m | c1:7 |
}

\score {
  <<
    \new ChordNames {
      \accords
    }
    \new StaffGroup <<
      \new Staff \with {
        instrumentName = "Mélodie"
      } {
        \melodie
      }
      \new Staff \with {
        instrumentName = "Harmonie"
      } {
        \harmonie
      }
    >>
  >>
  \layout { }
  \midi {
    \tempo 4 = 80
  }
}