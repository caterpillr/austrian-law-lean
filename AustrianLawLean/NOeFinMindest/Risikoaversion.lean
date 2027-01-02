import AustrianLawLean.Grundlagen.Wertung

/-!
# Mindestanforderungen an eine risikoaverse Ausrichtung der Finanzgebarung (Niederösterreich, Gesetzesnummer 20001032)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Verordnung „Mindestanforderungen an eine risikoaverse Ausrichtung der Finanzgebarung“, Gesetzesnummer 20001032,
Fassung, die am 2. Jänner 2027 gilt (abgerufen am 1. Jänner 2027). Dokumentnummern (`LNO…`) der zitierten Paragraphen: § 1
`LNO40010948`, § 3 `LNO40010950`, § 8 `LNO40010955`. Die Verordnung beruht nach ihrer Präambel auf § 3 Abs 9 des Gesetzes über
die risikoaverse Finanzgebarung (NÖ GRFG, LGBl. 3001-0), verordnet am 20. Mai 2014.

Das NÖ GRFG (Gesetzesnummer 20001033) gilt; sein § 3 Abs 9 verlangt diese Verordnung. Nach § 2 Abs 1 GRFG (`LNO40010958`) sind Rechtsträger „das Land
Niederösterreich und sonstige Rechtsträger, die dem Sektor Länder zugerechnet werden“, soweit das Land ihre Organisation regelt. Für
Gemeinden gilt die Verordnung danach nicht (für sie §§ 69a bis 69e NÖ Gemeindeordnung 1973, nicht modelliert). Alle Ergebnisse setzen
voraus, dass ein solcher Rechtsträger handelt und keine „geringe Finanzgebarung“ im Sinn des § 7 hat; solche Rechtsträger haben nur die
Bestimmungen zum Liquiditäts-, operationalen und Rechtsrisiko zu beachten, also weder § 1 noch § 3.

Modelliert sind § 1 Z 1, Z 2 und Z 6 (Kredite, kurzfristige Kassenveranlagung, Vertragspartner), § 3 Z 4 und Z 6 (Währung, derivative
Geschäfte) und § 8 (Geltungsbeginn am 1. Juni 2014). Alles Tatsächliche ist Eingabe. Die Funktionen außer `geltungsbeginn` antworten
vor dem 1. Juni 2014 mit `none`: die Verordnung ist dann nicht anwendbar.

Fassung: Gesetzesnummer `20001032`: § 1 (`LNO40010948`), § 3 (`LNO40010950`), § 8 (`LNO40010955`).

Fassung: Gesetzesnummer `20001033`: § 2 (`LNO40010958`).

## Geltungsbeginn

Nach § 8 tritt die Verordnung am 1. Juni 2014 in Kraft. Das Datum wird als Zahl JJJJMMTT übergeben (`stichtag`, 1. Juni 2014 =
`20140601`). Vor dem Geltungsbeginn antwortet die Funktion mit `none`.

## Lesarten

* **Restlaufzeit „bis maximal 12 Monate“ (§ 1 Z 2).** Gezählt werden volle Monate. Eine Restlaufzeit von genau zwölf vollen Monaten
  ist zulässig, wenn keine weiteren Tage dazukommen; jeder Tag darüber macht sie unzulässig. Diese Zählweise ist eine Lesart, der
  Text sagt sie nicht ausdrücklich.
* **Kassenveranlagungen (§ 1 Z 2 und Z 3).** Die Frist gilt nur für Veranlagungen im Rahmen der Kassengebarung. Ob eine Veranlagung
  dazu gehört, ist eine Tatsache (Eingabe im Aufrufer festgelegt).
* **Zweck der Kreditaufnahme (§ 1 Z 1).** Ob ein Kredit zu einer mittel- oder langfristigen Veranlagung dient, ist eine Tatsache
  (Eingabe). Das Verbot gilt nach dem Wortlaut für Kredite, nicht für andere Geschäfte.
* **Fremdwährung (§ 3 Z 4).** Ein Kredit oder eine Anleihe in Fremdwährung ist nur zulässig, wenn der Währungstausch zeitgleich und
  fristenkonform vereinbart wird. Ob das der Fall ist, ist eine Wertung (Eingabe).
* **Alte Fremdwährungsfinanzierungen (§ 6 Abs 4 NÖ GRFG).** Für vor dem 1. Juni 2014 bestehende Fremdwährungsfinanzierungen „können“
  Anschlussfinanzierungen (Rollierungen) vereinbart werden, wenn das sparsam, wirtschaftlich, zweckmäßig und im Risiko vertretbar ist. Ob
  diese Ausnahme zusteht, ist die Wertung `altRollierung` (`nein`, wenn es keine solche Rollierung ist). `nein` kommt nur, wenn Tausch und
  Ausnahme sicher fehlen.
* **Derivate (§ 3 Z 6).** „nur mit einem entsprechenden Grundgeschäft“ nennt eine notwendige Bedingung. Ohne Grundgeschäft ist das `nein`,
  mit ihm steht die Vorgabe nicht entgegen.
* **Vertragspartner (§ 1 Z 6).** „Zum Zeitpunkt des Abschlusses von Finanzgeschäften“ gilt die Bonitätsvorgabe für alle Finanzgeschäfte,
  nicht nur für Kredite.

## Rechtsprechung

Suche nach dem Titel laut Abfrage vom 1. Jänner 2027 (Justiz, Vwgh, Vfgh, Lvwg): kein Treffer. Zu § 1 Z 2 und § 3 Z 4 wurde kein Rechtssatz
gefunden, der über den Wortlaut hinausgeht.

## Befunde

* **Die Zwölf-Monats-Grenze hat eine Grenze von einem Tag (`NOeFinMindest.kassenRestlaufzeit`).** Bei zwölf vollen Monaten und einem weiteren
  Tag ist die Veranlagung `nein`, bei genau zwölf Monaten `ja`.
* **Der Währungstausch entscheidet nur, wenn der Kredit nicht auf Euro lautet (`NOeFinMindest.fremdwaehrung`).** Ein Euro-Kredit braucht
  keinen Tausch, ein Fremdwährungskredit, bei dem Tausch und Ausnahme des § 6 Abs 4 GRFG sicher fehlen, ist `nein`.
* **Der Geltungsbeginn ist ein Datum, kein Jahr (`NOeFinMindest.geltungsbeginn`).** Am 31. Mai 2014 gilt die Verordnung noch nicht.

## Nicht modelliert

* § 1 Z 3 (Instrumente der Kassengebarung: Sicht-, Spar- und Termineinlagen, Kassenobligationen, Anleihen mit Restlaufzeit bis zwölf Monate):
  Liste von Instrumenten; „gleichartige Instrumente“ ist eine Wertung.
* § 1 Z 4 und Z 5 (risikoaverse Veranlagung, Richtlinien, Kleinvolumen im gemanagten Fonds): Wertungen ohne Rechenregel.
* § 1 Einleitung (Kreditrisiko, „soll sicherstellen“): Zielsatz.
* § 2 (Liquidität: Rahmenbeschlüsse, Restlaufzeit, Marktgängigkeit): Sollvorschriften mit „soll“ oder „ist darauf zu achten“.
* § 3 Z 1 (Strategie für das Zinsänderungsrisiko), Z 2 und Z 3 (Zinstauschverträge und Zinsabsicherung), Z 5 (Zinsart der
  Zahlungsverpflichtung): Gestaltungsvorgaben ohne Rechenregel. § 3 Einleitung (Marktrisiko, „soll sicherstellen“): Zielsatz.
* § 4 (operationales Risiko: Vier-Augen-Prinzip, Stellvertretung, internes Kontrollsystem): Pflichten ohne Rechenregel.
* § 5 (Reputationsrisiko: rechtzeitige Erfüllung, Prüfung des Vertragspartners, Rating): Wertungen.
* § 6 (Rechtsrisiko: standardisierte Vertragsdokumentation, österreichisches Recht und Gerichtsstand, Beobachtung von Rechtsänderungen):
  „sollten“ und „grundsätzlich“ sind Sollvorschriften; die Schlussteile gelten für alle Unterpunkte von Z 1.
* § 7 (Rechtsträger mit geringer Finanzgebarung): als Annahme im Kopf, nicht als Eingabe.
* §§ 69a bis 69e NÖ Gemeindeordnung 1973 (Finanzgeschäfte der Gemeinden; nach § 69d Abs 2 sind Fremdwährungsfinanzierungen unzulässig).

-/

namespace AustrianLawLean.NOeFinMindest

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 8 (Inkrafttreten am 1. Juni 2014): `stichtag` im Format JJJJMMTT. Vor dem Geltungsbeginn `none`, danach `ja`. Der Tag selbst gilt.
@key p8
-/
def geltungsbeginn (stichtag : Nat) : Option Wertung :=
  if stichtag < 20140601 then none else some ja

/-- § 1 Z 2 („dürfen nur kurzfristig bis maximal 12 Monate erfolgen“, Veranlagung im Rahmen der Kassengebarung): `monate` sind die
vollen Monate der Restlaufzeit, `ueberVolleMonate` sagt, dass die Restlaufzeit darüber hinausgeht (Tatsache). Zulässig (`ja`) ist
eine Restlaufzeit von höchstens zwölf vollen Monaten; ein Tag darüber ist `nein`. Vor dem Geltungsbeginn `none`.
@key p1/z2
@nicht-modelliert p1/z3: Liste der Kassen-Instrumente (Sicht-, Spar-, Termineinlagen, Kassenobligationen, Anleihen bis zwölf Monate), „gleichartige Instrumente“ ist eine Wertung
@nicht-modelliert p1/z4: risikoaverse Veranlagung mittel- bis langfristig, Richtlinien; Sollvorschrift ohne Rechenregel
@nicht-modelliert p1/z5: Kleinvolumen im gemanagten Fonds, eingeschränktes Risikomanagement; Wertung
@nicht-modelliert p1/t1: Zielsatz „soll sicherstellen“ des Kreditrisikos, Einleitung
-/
def kassenRestlaufzeit (stichtag monate : Nat) (ueberVolleMonate : Bool) : Option Wertung :=
  if stichtag < 20140601 then none
  else some (if monate < 12 ∨ (monate = 12 ∧ ueberVolleMonate = false) then ja else nein)

/-- § 1 Z 1 („dürfen nicht zum Zweck mittel- und langfristiger Veranlagungen erfolgen“): Dient der Kredit einem solchen Zweck
(`zweckMittelLangfristig`, Tatsache), ist das `nein`. Vor dem Geltungsbeginn `none`.
@key p1/z1
-/
def kreditZweck (stichtag : Nat) (zweckMittelLangfristig : Bool) : Option Wertung :=
  if stichtag < 20140601 then none
  else some (if zweckMittelLangfristig then nein else ja)

/-- § 3 Z 4 („nur zulässig, wenn diese auf Euro lauten, oder … zeitgleich … mittels eines Währungstauschvertrages“): Lautet der
Kredit auf Euro, ist die Vorgabe erfüllt (`ja`). Sonst hängt es am Tausch (Wertung) oder an der Ausnahme für Rollierungen alter
Fremdwährungsfinanzierungen (§ 6 Abs 4 NÖ GRFG, `altRollierung`). Vor dem Geltungsbeginn `none`.
@key p3/z4
-/
def fremdwaehrung (stichtag : Nat) (lautetEuro : Bool) (tauschFristenkonform altRollierung : Wertung) : Option Wertung :=
  if stichtag < 20140601 then none
  else some (if lautetEuro then ja else oder tauschFristenkonform altRollierung)

/-- § 3 Z 6 („Derivative Finanzgeschäfte dürfen nur mit einem entsprechenden Grundgeschäft abgeschlossen werden“): ohne
Grundgeschäft `nein`, mit ihm `ja` (die Vorgabe steht dann nicht entgegen). Vor dem Geltungsbeginn `none`.
@key p3/z6
@nicht-modelliert p3/z1: Sollvorschrift „soll sicherstellen“ zur Veranlagungsstrategie im Zinsänderungsrisiko, keine Rechenregel
@nicht-modelliert p3/z2: Zinstauschverträge und Umstieg zwischen variablen Zinsen, Gestaltungsvorgabe ohne Rechenregel
@nicht-modelliert p3/z3: Zinsabsicherungsgeschäfte (etwa Cap), Gestaltungsvorgabe ohne Rechenregel
@nicht-modelliert p3/z5: Verbindliche Vorgabe zur Zinsart der Zahlungsverpflichtung (ausschließlich variabel oder fix); nicht gerechnet
@nicht-modelliert p3/t1: Grundsatz „soll sicherstellen“ des Marktrisikos, Sollvorschrift ohne Rechenregel
-/
def derivatMitGrundgeschaeft (stichtag : Nat) (grundgeschaeft : Bool) : Option Wertung :=
  if stichtag < 20140601 then none
  else some (if grundgeschaeft then ja else nein)

/-- § 1 Z 6 („Zum Zeitpunkt des Abschlusses … muss der Vertragspartner eine gute Bonität … vorweisen können“) zusammen mit § 1 Z 1
und § 3 Z 4: Alle drei Vorgaben müssen stehen. Ein sicher fehlender Punkt ergibt `nein`. `ja` heißt nur, dass diese drei nicht
entgegenstehen; § 3 Z 5 (Zinsart) wird nicht geprüft. Vor dem Geltungsbeginn `none`.
@key p1/z6
-/
def kreditVorgaben (stichtag : Nat) (zweckOk fremdwaehrungOk partnerGut : Wertung) : Option Wertung :=
  if stichtag < 20140601 then none
  else some (und zweckOk (und fremdwaehrungOk partnerGut))

/-! ## Beispiele und Sätze -/

/-- Grenzfall: Zwölf volle Monate sind zulässig, zwölf Monate und ein Tag nicht. Elf Monate sind immer zulässig. -/
theorem nOeFinMindest_restlaufzeit_grenze :
    kassenRestlaufzeit 20240101 12 false = some ja ∧ kassenRestlaufzeit 20240101 12 true = some nein ∧
      kassenRestlaufzeit 20240101 11 true = some ja := by decide

/-- Wer 13 Monate festlegt, liegt sicher außerhalb der Vorgabe, gleich welche Tage dazukommen (nach dem Geltungsbeginn). -/
theorem nOeFinMindest_restlaufzeit_nein_ab_13 (m : Nat) (h : 13 ≤ m) (t : Bool) :
    kassenRestlaufzeit 20240101 m t = some nein := by
  have hn : ¬ (m < 12 ∨ (m = 12 ∧ t = false)) := by
    intro hc
    rcases hc with h1 | ⟨h1, _⟩ <;> omega
  simp [kassenRestlaufzeit, hn]

/-- Vor dem Geltungsbeginn antwortet keine Funktion (`none`), auch nicht für eine zulässige Laufzeit. -/
theorem nOeFinMindest_vor_geltung :
    kassenRestlaufzeit 20140531 12 false = none ∧ fremdwaehrung 20140531 true nein nein = none ∧
      derivatMitGrundgeschaeft 20140531 true = none := by decide

/-- Beispiel Fremdwährung: ohne Euro, Tausch und alte Rollierung `nein`; mit offenem Tausch `offen`; auf Euro immer `ja`. -/
theorem nOeFinMindest_fremdwaehrung_beispiele :
    fremdwaehrung 20240101 false nein nein = some nein ∧ fremdwaehrung 20240101 false offen nein = some offen ∧
      fremdwaehrung 20240101 true nein nein = some ja ∧ fremdwaehrung 20240101 false nein ja = some ja := by decide

/-- Derivate: ohne Grundgeschäft ist die Vorgabe verletzt, mit ihm nicht. -/
theorem nOeFinMindest_derivat_beispiele :
    derivatMitGrundgeschaeft 20240101 false = some nein ∧ derivatMitGrundgeschaeft 20240101 true = some ja := by decide

/-- Zweck: Ein Kredit zur mittel- oder langfristigen Veranlagung ist `nein`, ein anderer Kredit `ja`. -/
theorem nOeFinMindest_zweck_beispiele :
    kreditZweck 20240101 true = some nein ∧ kreditZweck 20240101 false = some ja := by decide

/-- Kreditvorgaben: Ein sicher fehlender Punkt ergibt `nein`, auch wenn der andere offen ist. -/
theorem nOeFinMindest_kreditVorgaben_beispiel :
    kreditVorgaben 20240101 ja nein offen = some nein ∧ kreditVorgaben 20240101 ja offen ja = some offen ∧
      kreditVorgaben 20240101 ja ja ja = some ja := by decide

/-- Geltungsbeginn: Vor dem 1. Juni 2014 ist die Verordnung nicht anwendbar (`none`); am 1. Juni 2014 selbst gilt sie (`ja`). -/
theorem nOeFinMindest_geltungsbeginn_grenze :
    geltungsbeginn 20140531 = none ∧ geltungsbeginn 20140601 = some ja := by decide

end AustrianLawLean.NOeFinMindest
