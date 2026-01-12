#set document(title: [], author: "Jakub Mańczak")
#set text(lang: "pl")

#show link: set text(fill: blue)
#show link: underline
#let check = sym.checkmark

Dataset: "Student Performance", #link("https://www.kaggle.com/datasets/neurocipher/student-performance")

Dane:
- hours studied (ilościowa)
  - porządkowa $->$ podział na małą, odpowiednią ilość i wzorową ilość czasu w nauce
- previous score (ilościowa)
- extracurriculars (nominalna)
- sleep hours (ilościowa)
  - porządkowa $->$ podział na niedobór, odpowiednią ilość i nadmiar snu
- sample questions attempted (ilościowa)
- performance index (ilościowa)
  - porządkowa $->$ "performance level" (low, medium, high)

Skonstruowane dane (bo brakowało nominalnej):
- typ nauki: "przewaga teorii", "przewaga praktyki", "balans" na podstawie hours studied vs. sample questions attempted: po dychotomizacji sample questions attempted & hours studied, uzyskując dwie grupy poniżej i powyżej średniej, rekordy można uporządkować w kategorie tych uczących się dłużej z materiałów, tych uczących się dłużej na pytaniach, oraz tych u których obie kategorie padają po tej samej stronie średniej (ew. dzieląc ich jeszcze na tych przodujących w obu kategoriach i na tych spędzających mało czasu na obie czynności). \  \ (wypadałoby sprawdzić Pearsonem czy to ma sens, czy korelacja nie jest zbyt duża)

Pytania:
- Czy performance index różni się w zależności od zajęć dodatkowych (extracurriculars)? \ *różnica między grupami*
- Czy osoby chodzące na zajęcia dodatkowe śpią różne ilości czasu? *różnica między grupami*
- Czy typ nauki wpływa na performance level?
- Czy ilość snu koreluje z wynikami (performance index)? *związek między ilościową a ilościową*
- Czy performance index koreluje z previous score? *związek między ilościową a ilościową*


// #line(length: 100%, stroke: .5pt + gray) Wymagania:
// 
// Dane oraz 5 pytań badawczych, każde z udziałem dwóch zmiennych, należy dobrać tak, aby:
// - wśród zmiennych użytych w raporcie były co najmniej dwie zmienne nominalne, co najmniej jedna zmienna porządkowa
//   i co najmniej dwie zmienne ilościowe #check
// - co najmniej dwa z pytań dotyczyły różnicy między grupami #check
// - co najmniej dwa z pytań dotyczyły związku pomiędzy zmiennymi #check
// - badanie co najmniej jednej z hipotez używało metody nieparametrycznej *?*
// 
// *Konsultacje* w celu:
// + omówienia wybranego zestawu danych i kierunku pracy - przedstawienie:
//   - wczytanego w Pythonie zbioru
//   - pytań i hipotez badawczych
//   - zaplanowanych testów statystycznych (testów wstępnych i zależnych od ich wyników testów docelowych oraz post-hoc) odpowiednich do zweryfikowania hipotez
//   - zaplanowanych wykresów wizualizujących badany problem
// + obrony projektu - przedstawienie:
//   - kodu analizy w pliku .ipynb
//   - raportu w pliku .pdf
