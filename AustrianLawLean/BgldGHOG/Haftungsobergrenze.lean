import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Gemeinde-Haftungsobergrenzengesetz 2018

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Gemeinde-Haftungsobergrenzengesetz 2018, Gesetzesnummer 20001188, Fassung, die am 2. Jänner 2027
gilt (abgerufen am 1. Jänner 2027). Dokumentnummern (`LBG…`) der zitierten Paragraphen: § 2 `LBG40020329`, § 3 `LBG40020330`,
§ 4 `LBG40020331`, § 5 `LBG40020332`, § 7 `LBG40020334`; § 1 und § 6 sind nicht zitiert. Eine frühere oder künftige Fassung gibt es
im RIS nicht.

Modelliert: die Einhaltung der Haftungsobergrenze (§ 2 Abs 1 und 2), die Zulässigkeit neuer Haftungen (§ 4 Abs 1), die Risikovorsorge
(§ 4 Abs 2 Satz 3), die Rückführung einer Überschreitung und die Neuvergabe zu 20 % (§ 5 Abs 1 und 2). Summen, Bemessungen und alle
Tatsachen sind Eingaben.

Fassung: Gesetzesnummer `20001188`: § 2 (`LBG40020329`), § 3 (`LBG40020330`), § 4 (`LBG40020331`), § 5 (`LBG40020332`), § 7 (`LBG40020334`).

## Geltungsbeginn

Das Gesetz gilt nach § 7 für die Rechnungsjahre ab 2019. Für Rechnungsjahre vor 2019 antwortet `einhaltung` mit `none` (nicht geregelt).
Die Bemessung ist die Einnahme des Jahres t-2, also eine Eingabe.

## Lesarten

* **Obergrenze ohne Rundung (§ 2 Abs 2).** 75/100 der Bemessung B ist eine Obergrenze H = 3B/4 in Cent, kein ganzzahliger Betrag, wenn B
  nicht durch 4 teilbar ist. Der Text sagt nichts über Rundung. Das Modell prüft deshalb die Ungleichung ohne Rundung: Die Summe S ist
  zulässig genau dann, wenn 4 · S ≤ 3 · B. Damit entsteht kein Ergebnis `offen` aus der Rundung.
* **Bemessungsgrundlage (§ 2 Abs 2).** Einnahmen an öffentlichen Abgaben nach den Abschnitten 92 und 93 der Anlage 2 VRV 2015 ohne
  Landesumlage, in Cent. Das Modell prüft die Abschnitte nicht; die Bemessung ist eine Eingabe.
* **Umklassifizierung.** Nach § 5 Abs 2 Satz 1 gelten Umklassifizierungen nach ESVG 2010, die veränderte Zurechnungen von
  Haftungen bewirken, und sonstige Passivüberschreitungen nicht als Überschreitung. Ob eine Überschreitung allein darauf beruht, ist
  eine Eingabe; eine nur teilweise darauf beruhende Überschreitung ist nicht aufgeteilt.
* **Zurückführen mit 20 % (§ 5 Abs 1 Satz 2).** Gelesen als: Von den Verringerungen, die bis zum Erreichen der Obergrenze anfallen, darf
  höchstens ein Fünftel neu vergeben werden. Nach § 5 Abs 2 Satz 3 gilt dies nicht, wenn die Überschreitung aus einer Umklassifizierung
  oder sonstigen Passivüberschreitung folgt (Eingabe).

## Rechtsprechung

Suche nach dem Titel laut Abfrage vom 1. Jänner 2027 (Vwgh, Lvwg, Vfgh): kein Treffer. Zu § 2 bis § 5 wurde kein Rechtssatz gefunden,
der über den Wortlaut hinausgeht.

## Befunde

* **Eine Überschreitung ist nicht gleich einem Verstoß (`BgldGHOG.reduktionspflichtig`).** Eine Umklassifizierung nach ESVG 2010 oder eine
  sonstige Passivüberschreitung nimmt die Pflicht zur Rückführung weg (§ 5 Abs 2 Satz 1); die Überschreitung bleibt aber eine Tatsache.
* **Die Einhaltung ist exakt, auch wenn 75 % kein ganzer Cent sind (`BgldGHOG.bgldghog_einhaltung_sieben_acht`).** Bei einer Bemessung von 10 Cent
  ist eine Summe von 7 Cent zulässig, 8 Cent nicht.
* **Die Zulässigkeit einer neuen Haftung braucht alle Voraussetzungen (`BgldGHOG.voraussetzungen_nein_ohne_befristung`).** Fehlt die Befristung
  oder der bestimmte Betrag, ist das Ergebnis „nein“, auch wenn das besondere Interesse feststeht. `voraussetzungenErfuellt` prüft
  nur § 4 Abs 1, nicht die Obergrenze des § 2 und nicht die Gemeindeordnung.

## Nicht modelliert

* § 1 (Ziele, Geltungsbereich: Freistädte Eisenstadt und Rust, außerbudgetäre Einheiten): Eingaben der Summe.
* § 2 Abs 1: die Summe aller Gemeinden und ihrer Ausgliederungen ist eine Eingabe.
* § 3 Abs 1 bis 6 (Ausweis, Positionen 1 bis 3, Nominalbetrag, Solidarhaftung anteilig, wirtschaftliche Betrachtung nach der Richtlinie
  2011/85/EU): Ausweis und Anteile sind Tatsachen.
* § 4 Abs 2 Satz 1 und 4 (Rückstellungen, Einzelbeurteilung): Wertung, nicht geprüft.
* § 4 Abs 2 Satz 2 (Planung im Voranschlag und im mittelfristigen Finanzplan nach § 66a Bgld. GemO 2003 oder den Stadtrechten): Verweis.
* § 5 Abs 2 Satz 2 („binnen angemessener Frist“): Wertung.
* § 6 (Verweisungen auf BWG und VRV 2015 in den Fassungen von 2018): nicht nachvollzogen.
* Neben diesem Gesetz steht die Gemeindeordnung: § 73 Bgld. GemO 2003 (Ausschluss von Haftungen, `BgldGO.Haushaltsfuehrung`) und die
  Genehmigung der Landesregierung nach § 87; beide sind hier nicht geprüft. Das Eisenstädter Stadtrecht 2003 ist nicht gelesen.
  Die Vorgängerverordnung LGBl. Nr. 58/2012 ist nicht modelliert. Die Verordnung über die Bildung von Hegeringen (Burgenland,
  20000734) ist nur ein Suchtreffer wegen gleicher Ortsnamen und betrifft dieses Gesetz nicht.

-/

namespace AustrianLawLean.BgldGHOG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 2 Abs 1 und 2 (Rechnungsjahr t ab 2019, § 7): Die Summe der nominellen Haftungen darf die Obergrenze 3/4 der Bemessung nicht
übersteigen. Ohne Rundung: zulässig genau dann, wenn 4 · Summe ≤ 3 · Bemessung (in Cent). Vor 2019 `none`.
@key p2/abs1
@key p2/abs2
@key p7
-/
def einhaltung (rechnungsjahr summeCent bemessungCent : Nat) (durchUmklassifizierungOderPassiv : Bool) : Option Wertung :=
  if rechnungsjahr < 2019 then none
  else some (if 4 * summeCent ≤ 3 * bemessungCent || durchUmklassifizierungOderPassiv then ja else nein)

/-- § 5 Abs 1 Satz 1 und Abs 2 Satz 1 (ab Rechnungsjahr 2019, vorher `none`): Eine Überschreitung (4 · Summe > 3 · Bemessung) ist
zurückzuführen, außer sie beruht auf einer Umklassifizierung oder auf einer sonstigen Passivüberschreitung (Tatsache, Eingabe).
@key p5/abs1/satz1
@key p5/abs2/satz1
-/
def reduktionspflichtig (rechnungsjahr summeCent bemessungCent : Nat) (durchUmklassifizierungOderPassiv : Bool) : Option Bool :=
  if rechnungsjahr < 2019 then none
  else some (decide (3 * bemessungCent < 4 * summeCent) && !durchUmklassifizierungOderPassiv)

/-- § 5 Abs 1 Satz 2 und Abs 2 Satz 3 (Lesart, siehe Kopf): Neu vergeben werden höchstens 20 % der Verringerung, ganzzahlig
5 · neu ≤ Verringerung. Beruht die Überschreitung auf einer Umklassifizierung oder sonstigen Passivüberschreitung, ist diese
Grenze nicht anzuwenden (§ 5 Abs 2, letzter Satz). Das Anstreben der Reduktion binnen angemessener Frist (§ 5 Abs 2 Satz 2) ist eine
Wertung und nicht gerechnet. Die Verringerung zählt nur bis zum Erreichen der Obergrenze (Eingabe).
@key p5/abs1/satz2
@key p5/abs2/satz2
-/
def neuvergabeZulaessig (verringerungCent neuCent : Nat) (durchUmklassifizierungOderPassiv : Bool) : Bool :=
  durchUmklassifizierungOderPassiv || decide (5 * neuCent ≤ verringerungCent)

/-- § 4 Abs 1 Z 1 und 2: Eingaben einer neuen Haftung. Nicht festgestellte Wertungen sind mit `offen` anzugeben. -/
structure NeueHaftung where
  /-- Z 1: besonderes Interesse der Gemeinde. -/
  besonderesInteresse : Wertung
  /-- Z 1: ordnungsgemäße Verzinsung und Tilgung nachgewiesen. -/
  verzinsungTilgungNachgewiesen : Wertung
  befristet : Bool
  betragZiffernmaessig : Bool

/-- Die Voraussetzungen des § 4 Abs 1 (nicht die Obergrenze des § 2 und nicht die Genehmigung nach der Gemeindeordnung): Nötig
sind Befristung und ziffernmäßig bestimmter Betrag; dann entscheiden die beiden Wertungen. Fehlt eine Tatsache, ist das Ergebnis
`nein`. `ja` heißt nur ‚§ 4 Abs 1 steht nicht entgegen‘.
@key p4/abs1
-/
def voraussetzungenErfuellt (h : NeueHaftung) : Wertung :=
  if h.befristet && h.betragZiffernmaessig then und h.besonderesInteresse h.verzinsungTilgungNachgewiesen else nein

/-- § 4 Abs 2 Satz 3 („insbesondere dann überwiegend wahrscheinlich, wenn eine Haftung für den jeweiligen Rechtsträger bereits einmal in
Anspruch genommen wurde“; Lesart: der Satz macht diesen Fall zum `ja`).
@key p4/abs2
-/
def wahrscheinlichInAnspruch (einmalInAnspruchGenommen : Bool) (sonst : Wertung) : Wertung :=
  if einmalInAnspruchGenommen then ja else sonst

/-! ## Beispiele und Sätze -/

/-- Grenzfall: Bei Summe gleich Obergrenze ist die Einhaltung gegeben, einen Cent darüber nicht. -/
theorem bgldghog_einhaltung_grenze :
    einhaltung 2019 750000000 1000000000 false = some ja ∧ einhaltung 2019 750000001 1000000000 false = some nein := by decide

/-- Beispiel ohne ganzen Cent: Bei 10 Cent Bemessung sind 7 Cent zulässig (7,5 Cent Obergrenze), 8 Cent nicht. -/
theorem bgldghog_einhaltung_sieben_acht :
    einhaltung 2019 7 10 false = some ja ∧ einhaltung 2019 8 10 false = some nein := by decide

/-- Vor dem Geltungsbeginn nicht geregelt. -/
theorem einhaltung_vor_2019 : einhaltung 2018 0 1000000000 false = none := by decide

/-- Allgemein: Ab 2019 ist die Einhaltung genau dann `nein`, wenn 4 · Summe größer als 3 · Bemessung ist. -/
theorem bgldghog_einhaltung_nein_iff (t summe b : Nat) (hj : 2019 ≤ t) :
    einhaltung t summe b false = some nein ↔ 3 * b < 4 * summe := by
  have ht : ¬ t < 2019 := by omega
  unfold einhaltung
  simp only [ht, ↓reduceIte, Bool.or_false, decide_eq_true_eq]
  by_cases hs : 4 * summe ≤ 3 * b
  · have h' : ¬ 3 * b < 4 * summe := by omega
    simp [hs, h']
  · have h' : 3 * b < 4 * summe := by omega
    simp [hs, h']

/-- Beispiel Reduktion: Überschreitung durch Umklassifizierung oder Passivüberschreitung ist keine Pflicht, sonst schon. -/
theorem bgldghog_reduktion_umklassifizierung : reduktionspflichtig 2019 100 100 true = some false := by decide
theorem bgldghog_reduktion_pflicht : reduktionspflichtig 2019 100 100 false = some true := by decide

/-- Eine Überschreitung nur durch Umklassifizierung oder Passivüberschreitung verletzt die Obergrenze nicht (§ 5 Abs 2). -/
theorem bgldghog_passiv_kein_verstoss : einhaltung 2019 8 10 true = some ja := by decide

/-- Grenzfall 20 %: Bei 100 Cent Verringerung darf 20 neu vergeben werden, 21 nicht. -/
theorem bgldghog_neuvergabe_grenze : neuvergabeZulaessig 100 20 false = true ∧ neuvergabeZulaessig 100 21 false = false ∧
    neuvergabeZulaessig 100 21 true = true := by decide

/-- Allgemein: Die Neuvergabe ist zulässig genau dann, wenn sie höchstens ein Fünftel der Verringerung ist. -/
theorem bgldghog_neuvergabe_iff (v n : Nat) : neuvergabeZulaessig v n false = true ↔ 5 * n ≤ v := by
  unfold neuvergabeZulaessig
  simp

/-- Ohne Befristung ist die neue Haftung nicht zulässig, auch wenn das besondere Interesse feststeht. -/
theorem voraussetzungen_nein_ohne_befristung (h : NeueHaftung) (hb : h.befristet = false) : voraussetzungenErfuellt h = nein := by
  simp [voraussetzungenErfuellt, hb]

/-- Beispiel: befristet, bestimmter Betrag und beide Wertungen bejaht ergibt `ja`. -/
theorem voraussetzungen_ja_beispiel :
    voraussetzungenErfuellt
      { befristet := true, betragZiffernmaessig := true,
        besonderesInteresse := ja, verzinsungTilgungNachgewiesen := ja } = ja := by decide

/-- Nicht-Leerheit: Ein offenes besonderes Interesse bleibt offen. -/
theorem voraussetzungen_offen_beispiel :
    voraussetzungenErfuellt
      { befristet := true, betragZiffernmaessig := true,
        besonderesInteresse := offen, verzinsungTilgungNachgewiesen := ja } = offen := by decide

/-- Eine frühere Inanspruchnahme macht die Wahrscheinlichkeit zu `ja`. -/
theorem wahrscheinlich_nach_frueherer_inanspruchnahme (s : Wertung) :
    wahrscheinlichInAnspruch true s = ja := by
  simp [wahrscheinlichInAnspruch]

end AustrianLawLean.BgldGHOG
