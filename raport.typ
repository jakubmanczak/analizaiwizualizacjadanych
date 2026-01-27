#set document(title: [], author: "Jakub Mańczak")
#set text(lang: "pl")

#let tw-red = oklch(65.6%, 0.241, 354.308deg)
#let tw-green = oklch(69.6%, 0.17, 162.48deg)
#let tw-darkemerald = oklch(43.2%, 0.095, 166.913deg)

#show link: set text(fill: blue)
#show link: underline
#set list(marker: [---])
#show math.equation: it => {
  show regex(`\d*\.\d+`.text): num => num.text.replace(".",",")
  it
}
#show figure.where(kind: table): set figure.caption(position: top)

// /*
#page(
  background: [
    #box(width: 100%, height: 100%, fill: tw-darkemerald)
    #place(center + horizon, image(height: 150%, "network.svg"))
    #place(center + horizon, dx: -1em,
      rotate(-15deg, image(width: 150%, "plot.svg"))
    )
    #place(center + horizon, box(width: 100%, height: 100%, fill: tw-darkemerald.transparentize(5%)))
  ]
)[
  #show text: smallcaps
  #set text(size: 1.75em, fill: white)
  #set align(center)

  #v(8em)
  projekt zaliczeniowy #v(-.7em)

  #text(size: 1.5em)[Analiza i Wizualizacja Danych] #v(1em)

  Jakub Mańczak #v(1fr) #text(size: .7em)[2026]
]
// */

#set page(numbering: "1/1")

#outline()

= Dane

Wybrane dane dotyczą osiągów i wybranych charakterystyk uczniów. Każda z obserwacji w~rzędach zawiera dane dotyczące jednego~ucznia. Zestaw danych zawiera 10 tys. obserwacji. W~kolumnach znajdują się~dane takie~jak:
  - *liczba godzin poświęconych przez danego ucznia na naukę*, na skali ilościowej, z~wartościami w~zakresie 1-9,

  - *poprzedni wynik*, na skali ilościowej, z~wartościami w~zakresie 40-99,
  - *udział w zajęciach dodatkowych*, na skali nominalnej, z wartościami "tak" i "nie",
  - *liczba godzin codziennego snu*, na skali ilościowej, z~wartościami w~zakresie 4-9,
  - *liczba przykładowych pytań przejrzanych przez ucznia*, na skali ilościowej, \ z~wartościami w~zakresie 0-9,
  - *indeks osiągów*, na skali ilościowej, z~wartościami w~zakresie 10-100.

Dostosowano nazwy kolumn, tłumacząc je na język polski i zmieniając formę zapisu.

Ponadto utworzono dwie nowe zmienne:
- podzielono *liczbę godzin codziennego snu* na *kategorie*: "niedobór" (mniej niż 6 godzin), "norma" i "nadmiar" (więcej niż 7 godzin), uzyskując zmienną porządkową *kategoria snu*,

- na podstawie zmiennych _udział w~zajęciach nieobowiązkowych_ oraz _liczba przykładowych pytań przejrzanych przez ucznia_ utworzono zmienną *typ nauki*. Każdej obserwacji przypisano jedną z trzech kategorii: "przewaga praktyki", "przewaga teorii" lub "balans", w zależności od relacji obu wymienionych wcześniej zmiennych do ich median w zbiorze.

Dane pobrano z serwisu Kaggle (autor: _neurocipher_); konkretny zestaw danych znajduje się na~stronie #link("kaggle.com/datasets/neurocipher/student-performance").

#pagebreak()
= Metody

#let q1 = [
  Czy udział w zajęciach dodatkowych różnicuje indeks osiągów?
]
== Pytanie 1: #q1

Pytanie badawcze: #q1

Hipoteza badawcza: Udział w zajęciach dodatkowych różnicuje indeks osiągów.

W celu doboru odpowiedniego testu wykonano test normalności, którego wyniki ukazuje @pyt1-normalnosc.

#figure(
  caption: [Wyniki testu normalności osiągów względem uczestnictwa w zajęciach dodatkowych.],
  table(columns: 4,
    [], [$W$], [$p$], [Normalność],
    [#text(size: .7em)[Uczestnictwo w zajęciach dodatkowych]], [], [], [],
    [Tak], [$0.983$], [$<0.001$], [Fałsz],
    [Nie], [$0.984$], [$<0.001$], [Fałsz]
  )
) <pyt1-normalnosc>

Wobec niespełnienia założenia normalności rozkładu, zastosowano test nieparametryczny *U~Manna-Whitneya*.

#let q2 = [
  Czy udział w zajęciach dodatkowych różnicuje kategorie snu?
]
== Pytanie 2: #q2

Pytanie badawcze: #q2

Hipoteza badawcza: Udział w zajęciach dodatkowych różnicuje kategorii snu.

Z uwagi na rodzaje zmiennych, zastosowano test *U~Manna-Whitneya*.

#let q3 = [Czy typ nauki różnicuje indeks osiągów?]
== Pytanie 3: #q3

Pytanie badawcze: #q3

Hipoteza badawcza: Typ nauki różnicuje indeks osiągów.

W celu doboru odpowiedniego testu wykonano test normalności, którego wyniki ukazuje @pyt3-normalnosc, oraz test jednorodności wariancji Levene'a ($W=10.991$; $p < 0.001$).

#figure(
  caption: [Wyniki testu normalności osiągów względem typu nauki.],
  table(columns: 4,
    [], [$W$], [$p$], [Normalność],
    [#text(size: .7em)[Typ nauki]], [], [], [],
    [Teoria],   [$0.970$], [$<0.001$], [Fałsz],
    [Balans],   [$0.984$], [$<0.001$], [Fałsz],
    [Praktyka], [$0.969$], [$<0.001$], [Fałsz]
  )
) <pyt3-normalnosc>

Wobec niespełnienia założenia normalności rozkładu i założenia jednorodności wariancji, zastosowano test *Kruskala-Wallisa*.

Z uwagi na istotny wynik zastosowano również test post-hoc Dunn.

#let q4 = [Czy ilość snu koreluje z indeksem osiągów?]
== Pytanie 4: #q4

Pytanie badawcze: #q4

Hipoteza badawcza: Ilość snu koreluje z indeksem osiągów.

W celu doboru odpowiedniego testu wykonano test normalności rozkładu łącznego \ ($"HZ"=61.677$; $p < 0.001$; $"Normalność" = "Fałsz" $).

Wobec niespełnienia założenia normalności rozkładu łącznego, zastosowano test istotności współczynnika korelacji *Spearmana*.

#let q5 = [Czy poprzedni wynik koreluje z indeksem osiągów?]
== Pytanie 5: #q5

Pytanie badawcze: #q5

Hipoteza badawcza: Poprzedni wynik koreluje z indeksem osiągów.

W celu doboru odpowiedniego testu wykonano test normalności rozkładu łącznego \ ($"HZ" = 55.371$; $p < 0.001$; $"Normalność" = "Fałsz"$).

Wobec niespełnienia założenia normalności rozkładu łącznego, zastosowano test istotności współczynnika korelacji *Spearmana*.

#pagebreak()
= Wyniki

== Pytanie 1: #q1

$H_0$: $F_1 = F_2$: Udział w zajęciach dodatkowych nie różnicuje indeksu osiągów. \
$H_1$: $F_1 != F_2$: Udział w zajęciach dodatkowych różnicuje indeks osiągów.

Przeprowadzono test U Manna-Whitneya, którego wyniki ukazuje @pyt1-mwu.

#pad(y: 1em)[
  #figure(
    caption: [
      Wyniki testu U Manna-Whitneya dla pytania 1. \
      $"RBC"$: współczynnik korelacji rangowo-dwuseryjnej,
      IQR: rozstęp ćwiartkowy.
    ]
  )[
    #table(columns: 9, align: center, stroke: none,
      table.header(
        table.vline(start: 1), table.hline(start: 1), [], table.vline(), table.cell(colspan: 5)[*Indeks osiągów*], table.vline(), table.cell(colspan: 3)[*Test U Manna-Whitneya*], table.vline(),
        table.hline(),
        table.cell(align: start)[
          #align(horizon, text(size: .75em)[
            Uczestnictwo w zaj. dod.
          ])
        ], $n$, $italic("med")$, $I Q R$, $italic("min")$, $italic("max")$, $U$, $p$, $italic("RBC")$,
      ),
      table.hline(),
      table.cell(align: start)[nie], $5052$, $55$, $30$, $10$, $99$, $12814910.500$, $0.028$, $0.025$,
      table.cell(align: start)[tak], $4948$, $55$, $30$, $11$, $100$, [], $*$, [],
      table.hline()
    )
    #align(center, move(dy: -.5em, text(size: .75em)[
      $* - #h(.5em) p lt.eq.slant 0.05$
    ]))
  ]  <pyt1-mwu>
]

Z uwagi na wartość $p$ ($p = 0.028; p < 0.05$) odrzuca się $H_0$ i przyjmuje $H_1$. Udział w zajęciach statystycznie istotnie różnicuje indeks osiągów.

#pad(y: 1em, figure(
  caption: [
    Rozkład wartości indeksu osiągów według grup pytania 1. \
    Zielony trójkąt oznacza średnią, a pomarańczowa linia medianę.
  ],
  image(width: 70%, "pyt1-rozklad-boxplot.svg")
))

Co ważne jednak, współczynnik korelacji rangowo-dwuseryjnej ($"RBC" = 0.025$) oraz~średnie i~mediany grup ($"med"_"tak" = "med"_"nie" = 55;$ $overline(X)_"tak" = 55.700;$ $overline(X)_"nie" = 54.750$) wskazują na bardzo małą siłę~efektu. Oznacza to, że jest to różnicowanie nieistotne interpretacyjnie.

#block(width: 100%, breakable: false)[
  == Pytanie 2: #q2

  $H_0$: $F_1 = F_2$: Udział w zajęciach dodatkowych nie różnicuje kategorii snu. \
  $H_1$: $F_1 != F_2$: Udział w zajęciach dodatkowych różnicuje kategorie snu.

  Przeprowadzono test U Manna-Whitneya, którego wyniki ukazuje @pyt2-mwu.

  #pad(y: 1em)[
    #figure(
      caption: [Wyniki testu U Manna-Whitneya dla pytania 2.]
    )[
      #table(columns: 9, align: center, stroke: none,
        table.header(
          table.vline(start: 1), table.hline(start: 1), [], table.vline(), table.cell(colspan: 5)[*Kategoria snu (1-3)*], table.vline(), table.cell(colspan: 3)[*Test U Manna-Whitneya*], table.vline(),
          table.hline(),
          table.cell(align: start)[
            #align(horizon, text(size: .75em)[
              Uczestnictwo w zaj. dod.
            ])
          ], $n$, $italic("med")$, $I Q R$, $italic("min")$, $italic("max")$, $U$, $p$, $italic("RBC")$,
        ),
        table.hline(),
        table.cell(align: start)[nie], $5052$, $2$, $2$, $1$, $3$, $12208824.500$, $0.033$, $-0.023$,
        table.cell(align: start)[tak], $4948$, $2$, $2$, $1$, $3$, [], $*$, [],
        table.hline()
      )
      #align(center, move(dy: -.5em, text(size: .75em)[
        $* - #h(.5em) p lt.eq.slant 0.05$
      ]))
    ] <pyt2-mwu>
  ]

  Z uwagi na wartość $p$ ($p = 0.033; p < 0.05$) odrzuca się $H_0$ i przyjmuje $H_1$. Udział w zajęciach dodatkowych statytycznie istotnie różnicuje kategorie snu.

  #pad(y: 1em, figure(
    caption: [Rozkład kategorii snu w zależności od udziału w zajęciach.],
    image(width: 70%, "pyt2-rozklad-boxplot.svg")
  ))

  Co ważne jednak, współczynnik korelacji rangowo-dwuseryjnej ($"RBC" = 0.023$) oraz średnie i~mediany grup ($"med"_"tak" = "med"_"nie" = 2$; $overline(X)_"tak" = 2.000, overline(X)_"nie" = 2.037$) wskazują na~bardzo~małą siłę~efektu. Oznacza to, że jest to różnicowanie nieistotne interpretacyjnie.

]

== Pytanie 3: #q3

$H_0$: $F_1 = F_2 = F_3$: Typ nauki nie różnicuje indeksu osiągów.  \
$H_1$: $F_i != F_j and i != j$: Typ nauki różnicuje indeks osiągów.

Przeprowadzono test Kruskala-Wallisa, którego wyniki ukazuje tabela @pyt3-kruskal.

#pad(y: 1em)[
  #figure(
    caption: [
      Wyniki testu U Manna-Whitneya dla pytania 3. \
      dof: stopnie swobody.
    ]
  )[
    #table(columns: 9, align: center, stroke: none,
      table.header(
        table.vline(start: 1), table.hline(start: 1), [], table.vline(), table.cell(colspan: 5)[*Indeks osiągów*], table.vline(), table.cell(colspan: 3)[*Test Kruskala-Wallisa*], table.vline(),
        table.hline(),
        table.cell(align: start)[
          #align(horizon, text(size: .75em)[
            typ nauki
          ])
        ], $n$, $italic("med")$, $I Q R$, $italic("min")$, $italic("max")$, $d o f$, $H$, [$p$ #text(size: 1em)[(nieskorygowane)]],
      ),
      table.hline(),
      table.cell(align: start)[balans], $5076$, $56$, $31$, $11$, $100$, $2$, $376.159$, $< 0.001$,
      table.cell(align: start)[praktyka], $2258$, $49$, $30$, $10$, $87$, [], [], $* * *$,
      table.cell(align: start)[teoria], $2666$, $59$, $31$, $23$, $99$, [], [], $* * *$,
      table.hline()
    )
    #align(center, move(dy: -.5em, text(size: .75em)[
      $* * * - #h(.5em) p < 0.001$
    ]))
  ] <pyt3-kruskal>
]

Wyliczono wielkość efektu $eta^2$: $ eta^2 = H/(n-1) = 376.159/9999 = 0.037$.

Przeprowadzono również test post-hoc Dunn, którego wyniki ukazuje @pyt3-dunn.

#figure(
  caption: [Wyniki testu post-hoc Dunn dla pytania 3.],
)[
  #table(columns: 4,
    [], [balans], [praktyka], [teoria],
    [balans],   [$1$],  $* * *$,   $* * *$,
    [praktyka], [$< 0.001$],   [$1$],  $* * *$,
    [teoria],   [$< 0.001$],   [$< 0.001$],   [$1$]
  )
  #align(center, move(dy: -.5em, text(size: .75em)[
    $* * * - #h(.5em) p < 0.001$
  ]))
] <pyt3-dunn>

Wielkość efektu jest interpretowana jako mała.

#figure(
  caption: [Rozkład indeksu osiągów w zależności od typu nauki.],
  image(width: 70%, "pyt3-rozklad-boxplot.svg")
) <rys-pyt3>

Różnice międzygrupowe, które ukazuje @rys-pyt3, są zauważalne, lecz podział na typy nauki nie jest głownym czynnikiem je różnicującym.

#block(width: 100%, breakable: false)[
  == Pytanie 4: #q4

  $H_0$: $rho_s = 0$: Ilość snu nie koreluje z indeksem osiągów. \
  $H_1$: $rho_s != 0$: Ilość snu koreluje z indeksem osiągów.

  Przeprowadzono test istotności współczynnika korelacji Spearmana, \ którego wyniki ukazuje @pyt4-spearman.

  #pad(y: 1em)[
    #figure(
      caption: [Wyniki testu Spearmana dla pytania 4.]
    )[
      #table(columns: 8, align: center, stroke: none,
        table.header(
          table.vline(start: 1), table.hline(start: 1), [], table.vline(), table.cell(colspan: 5)[*Rozkład zmiennej*], table.vline(), table.cell(colspan: 2)[*Test Spearmana*], table.vline(),
          table.hline(),
          table.cell(align: start)[
            #align(horizon, text(size: .75em)[
              zmienna
            ])
          ], $n$, $italic("med")$, $I Q R$, $italic("min")$, $italic("max")$, $rho_s$, $p$,
        ),
        table.hline(),
        table.cell(align: start)[indeks osiągów], $10000$, $55$, $31$, $10$, $100$, $0.045$, $< 0.001$,
        table.cell(align: start)[ilość snu], $10000$, $7$, $3$, $4$, $9$, [], $* * *$,
        table.hline()
      )
      #align(center, move(dy: -.5em, text(size: .75em)[
        $* * * - #h(.5em) p < 0.001$
      ]))
    ] <pyt4-spearman>
  ]

  Z uwagi na wartość $p$ ($p < 0.001$) odrzuca się $H_0$ i przyjmuje $H_1$. Ilość snu statystycznie istotnie koreluje z indeksem osiągów.

  #figure(
    caption: [Gęstość obserwacji: indeks osiągów według ilości snu],
    image(width: 70%, "pyt4-rozklad.svg")
  )

  Co ważne jednak, współczynnik $rho_s$ ($rho_s = 0.048$) wskazuje na bardzo małą siłę efektu. Oznacza to, że jest to korelacja nieistotna interpretacyjnie.
]

#block(width: 100%, breakable: false)[
  == Pytanie 5: #q5

  $H_0$: $rho_s = 0$: Poprzedni wynik nie koreluje z indeksem osiągów. \
  $H_1$: $rho_s != 0$: Poprzedni wynik koreluje z indeksem osiągów.

  Przeprowadzono test istotności współczynnika korelacji Spearmana, którego wyniki ukazuje @pyt5-spearman.

  #pad(y: 1em)[
    #figure(
      caption: [Wyniki testu Spearmana dla pytania 5.]
    )[
      #table(columns: 8, align: center, stroke: none,
        table.header(
          table.vline(start: 1), table.hline(start: 1), [], table.vline(), table.cell(colspan: 5)[*Rozkład zmiennej*], table.vline(), table.cell(colspan: 2)[*Test Spearmana*], table.vline(),
          table.hline(),
          table.cell(align: start)[
            #align(horizon, text(size: .75em)[
              zmienna
            ])
          ], $n$, $italic("med")$, $I Q R$, $italic("min")$, $italic("max")$, $rho_s$, $p$,
        ),
        table.hline(),
        table.cell(align: start)[indeks osiągów], $10000$, $55$, $31$, $10$, $100$, $0.921$, $< 0.001$,
        table.cell(align: start)[poprzedni wynik], $10000$, $69$, $31$, $40$, $99$, [], $* * *$,
        table.hline()
      )
      #align(center, move(dy: -.5em, text(size: .75em)[
        $* * * - #h(.5em) p < 0.001$
      ]))
    ] <pyt5-spearman>
  ]

  Z uwagi na wartość $p$ ($p < 0.001$) odrzuca się $H_0$ i przyjmuje $H_1$. Poprzedni wynik statystycznie istotnie pozytywnie koreluje z indeksem osiągów.

  #figure(
    caption: [Rozkład wartości indeksu osiągów według poprzedniego wyniku.],
    image(width: 70%, "pyt5-rozklad.svg")
  )

  Jak wskazuje współczynnik $rho_s$, siła efektu jest bardzo wysoka.
]
