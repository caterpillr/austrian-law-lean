import AustrianLawLean.SchPflG.Schulpflicht
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Verpflichtendes Kindergartenjahr in Niederösterreich: Wer, ab wann, Ausnahmen, Erfüllung (§ 19a NÖ KG 2006)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). NÖ
Kindergartengesetz 2006 (Gesetzesnummer 20000776): § 19a (`LNO40064971`, in dieser Fassung seit
31. Dezember 2022; eine spätere Fassung ist auch mit `--datum 2028-09-02` nicht kundgemacht).
Das RIS führt für dieses Landesgesetz keine amtliche Abkürzung; hier „NÖ KG 2006“.

Zitate:
* **§ 19a Abs 1 Satz 1 NÖ KG 2006:** „Die Eltern (Erziehungsberechtigten) sind verpflichtet, dafür
  Sorge zu tragen, dass ihre Kinder, die ihren Hauptwohnsitz in Niederösterreich haben und bis
  inklusive 1. September des jeweiligen Jahres den 5. Geburtstag haben, ab dem Zeitpunkt des mit
  September des jeweiligen Jahres beginnenden Kindergartenjahres, einen Kindergarten in
  Niederösterreich oder in einem anderen Bundesland besuchen.“
* **§ 19a Abs 1 Satz 2:** „Die Verpflichtung zum Kindergartenbesuch beginnt mit dem ersten Montag im
  September dieses Kindergartenjahres und endet mit Beginn der Hauptferien nach § 83 Abs. 2 NÖ
  Pflichtschulgesetz 2018, LGBl. Nr. 47/2018 in der geltenden Fassung.“
* **§ 19a Abs 2:** „Die Verpflichtung nach Abs. 1 kann auch durch den Besuch einer
  Tagesbetreuungseinrichtung gemäß § 3 Abs. 3 NÖ Kinderbetreuungsgesetz 1996, LGBl. 5065, oder im
  Rahmen der häuslichen Erziehung bzw. durch eine Tagesmutter/einen Tagesvater erfüllt werden.“
* **§ 19a Abs 3:** „Ausgenommen von der Verpflichtung gemäß Abs. 1 sind: 1. Kinder, die die
  Volksschule nach § 7 Schulpflichtgesetz 1985, BGBl.Nr. 76/1985, in der Fassung BGBl. I Nr. 113/2006,
  vorzeitig besuchen; 2. Kinder, bei welchen medizinische Gründe dem Besuch eines Kindergartens
  entgegenstehen oder dieser dadurch zu einer für das Kind unzumutbaren Belastung würde; 3. Kinder mit
  solchen gesundheitlichen Beeinträchtigungen oder Verhaltensweisen, die eine Gefährdung anderer
  Kinder oder eine unzumutbare Störung des Kindergartenbetriebes befürchten lassen; 4. Kinder, denen
  aufgrund der Entfernung zwischen Wohnort und Kindergarten bzw. nächstgelegener geeigneter
  institutioneller Kinderbetreuungseinrichtung der Besuch nicht zugemutet werden kann.“
* **§ 19a Abs 4 (Auszug):** „Auf Antrag der Eltern (Erziehungsberechtigten) oder in den Fällen des
  § 19a Abs. 3 Z 2 und 3 auf Antrag des Kindergartenerhalters hat die Bezirksverwaltungsbehörde mit
  Bescheid abweichend von § 73 Allgemeines Verwaltungsverfahrensgesetz 1991, BGBl.Nr. 51/1991 in der
  Fassung BGBl. I Nr. 161/2013, binnen einem Monat ab Antragstellung festzustellen, ob eine der
  Ausnahmen nach Abs. 3 Z 2 bis 4 vorliegt und davon die Hauptwohnsitzgemeinde in Kenntnis zu
  setzen.“
* **§ 19a Abs 8 (Auszug):** „Die Eltern (Erziehungsberechtigten) haben eine gewünschte andere
  Erfüllung ihrer Verpflichtungen gemäß Abs. 1 in Verbindung mit Abs. 2 außerhalb eines NÖ
  Landeskindergartens, sowie die Erfüllung ihrer Verpflichtungen gemäß Abs. 1 in Verbindung mit Abs. 2
  in einer anderen Gemeinde, der Hauptwohnsitzgemeinde, spätestens im November vor Beginn des
  verpflichtenden Kindergartenjahres bekanntzugeben. Eine Betreuung im Rahmen der häuslichen
  Erziehung oder bei einer Tagesmutter/einem Tagesvater ist gleichzeitig der Landesregierung
  anzuzeigen. Wenn mit großer Wahrscheinlichkeit anzunehmen ist, dass durch die Betreuung im Rahmen
  der häuslichen Erziehung oder bei der Tagesmutter/beim Tagesvater die Aufgaben und Zielsetzungen
  nach Abs. 7 und § 3 nicht in mindestens gleicher Weise erfüllt werden – dies liegt insbesondere dann
  vor, wenn ein erhöhter Sprachförderbedarf festgestellt wurde oder die Erfüllung der Bildungsaufgaben
  und der Werteerziehung nicht gewährleistet erscheint –, hat die Landesregierung binnen zwei Monaten
  ab Einlangen der Anzeige mit Bescheid den betroffenen Eltern (Erziehungsberechtigten)
  vorzuschreiben, dafür Sorge zu tragen, dass ihr Kind der Verpflichtung gemäß Abs. 1 oder 2
  nachkommt, und hat davon die Hauptwohnsitzgemeinde in Kenntnis zu setzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Beginn der
Schulpflicht kommt aus `SchPflG/Schulpflicht.lean` (SchPflG § 2 Abs 1), nicht neu modelliert.

## Rechtsprechung

Abgefragt am 5. Dezember 2026: `ris.py judikatur "Kindergartengesetz"` und `"Kindergartengesetz
§19a"` beim VwGH, `"Kindergarten"` und `"Besuchspflicht Kindergarten"` beim Landesverwaltungsgericht
(Lvwg), `"Kindergarten"` beim VfGH: jeweils null Treffer. Das Werkzeug kann das Land nicht
einschränken, die Abfrage ist daher nicht auf Niederösterreich beschränkt. Keine Rechtsprechung
gefunden; alles hier ist Wortlaut. Zum Schulbeginn bei Geburtstag am 1. September deckt sich die
Annahme mit einer Veröffentlichung des Amtsportals oesterreich.gv.at (keine Rechtsnorm; siehe
`SchPflG/Schulpflicht.lean`, Issue 80). Materialien (Issue #80, Stand 23. 12. 2026): Der Motivenbericht
Ltg.-298/K-4-2009 zur Einführung des § 19a und die ErläutRV 1494 BlgNR XXVII. GP zur 15a-Vereinbarung sind gelesen
(Fundstellen in `NOeKGG/Anschluss.lean`, Abschnitt Materialien); zur heutigen Wendung ‚inklusive‘ wurden keine
Materialien gefunden.
Abgefragt (Issue #80, Stand 9. 12. 2026): Volltextsuche der RIS-OGD-API in Vwgh, Vfgh und Lvwg zu Schulpflicht mit
Geburtstag am 1. September: keine Treffer zu § 2 SchPflG (nur LVwG Tirol, Geschäftszahl LVwG-2024/32/0517-6, § 24 Abs 4,
Volksschule nicht besucht; Bvwg-Treffer nach den Geschäftszahlen Fremdenrecht, nicht gelesen). Die 15a-Vereinbarung ist im RIS als Gesetzesnummer 20012012
geführt.

## Befunde

* **Immer genau ein Jahr (`pflichtjahre_ein_jahr`):** Für jedes Kind mit gültigem Geburtsdatum liegt
  das Jahr der ersten Pflicht unmittelbar vor dem Beginn der Schulpflicht. Auch ein Kind, das genau am
  1. September geboren ist, hat „bis inklusive 1. September“ den 5. Geburtstag und beginnt ein Jahr
  später, am 1. September des Jahres seines sechsten Geburtstags, mit der Schule: Es vollendet das
  sechste Lebensjahr mit Ablauf des 31. August (Anfang des Geburtstags, VwGH 95/08/0240), und der
  „folgende“ 1. September ist der Tag des Geburtstags (`SchPflG.Schulpflicht.beginn`). **Unter der
  Annahme** dieser Lesart von § 2 Abs 1 SchPflG (keine Rechtsprechung dazu; die strengere Lesart
  „folgend“ gleich „nach dem Geburtstag“ ergäbe für dieses eine Geburtsdatum zwei Pflichtjahre) ist
  die Pflicht genau ein Jahr lang. Für sie spricht das „inklusive“ des Landesgesetzes, das sonst
  keinen Zweck hätte.
* **Pflicht und Schulpflicht schließen sich aus (`verpflichtet_vor_schulpflicht`):** Wer nach dem
  Modell verpflichtet ist, ist im selben Jahr noch nicht schulpflichtig.
* **Ausnahmen gehen vor (`ausnahme_verdraengt_pflicht`):** Liegt einer der vier Ausnahmegründe des
  Abs 3 vor, ist das Kind nie „verpflichtet“.
* **Häusliche Erziehung braucht Anzeige, keine Genehmigung (`haeuslich_lage`):** Fehlt die Anzeige,
  ist die Pflicht nach Abs 8 verletzt; ist sie da, kann die Landesregierung die Erfüllung im
  Kindergarten nur vorschreiben, wenn sie große Wahrscheinlichkeit der Ungleichwertigkeit annimmt.

* **„Gefährdung oder unzumutbare Störung“ ist eine Wertung (AP 209c, `status_wie_bisher`, `status_monoton_exakt`,
  `status_offen_beispiele`):** Ob die gesundheitlichen Beeinträchtigungen oder Verhaltensweisen eines Kindes eine Gefährdung anderer
  Kinder oder eine unzumutbare Störung des Kindergartenbetriebes „befürchten lassen“ (Abs 3 Z 3), ist keine Tatsache, sondern eine
  Prognose und Bewertung. Sie steht im Modell auf `offen`, bis jemand sie entscheidet (früher `Bool := false`, also stillschweigend
  „keine Ausnahme“, und das Kind galt als `verpflichtet`). Bei offener Wertung ist das Ergebnis `Status.ausnahmeOffen`, nie
  `verpflichtet` und nie „keine Pflicht“: mit `ja` ist das Kind ausgenommen, mit `nein` entscheidet Z 4 (Entfernung), sonst ist es
  verpflichtet. Feststehendes schlägt das Offene: Hauptwohnsitz, Alter, Schulpflicht und die Ausnahmen Z 1 und Z 2 stehen vor der
  Wertung (`status_feststehend_schlaegt_offen`). Bewusst grob: Ist zugleich Z 4 gegeben, ist das Kind in beiden Verfeinerungen
  ausgenommen (Z 3 gegen Z 4), das Ergebnis bleibt dennoch `Status.ausnahmeOffen`, weil sich der Grund unterscheidet. Z 2 und Z 4 sind
  ebenfalls unbestimmte Rechtsbegriffe („unzumutbare Belastung“, „nicht zugemutet“); sie bleiben hier Tatsachen-Parameter mit
  Voreinstellung `false` und sind in der Kandidatenliste von AP 209c.

**Sicht ohne Grund `verpflichtetW` (Paket F2, `verpflichtetW_ja_gdw`, `verpflichtetW_monoton_exakt`, `verpflichtetW_beispiele`):**
Neben `status` gibt es die Antwort auf die Frage, ob das Kind zum Kindergartenbesuch verpflichtet ist, als `Wertung`: `ja` genau bei
`Status.verpflichtet`, `nein` bei allen entschiedenen Ausgängen außer `Status.verpflichtet` und auch dort, wo `status`
`Status.ausnahmeOffen` sagt, aber in beiden Verfeinerungen nicht verpflichtet ist (offene Gefährdung bei gegebener Entfernung: Z 3 gegen
Z 4); `offen` nur, wenn die Antwort an der Wertung der Z 3 hängt. Im Gitter des Pakets (ein Kind vom 15. März 2021 in den Jahren 2025 bis
2027, zwei Werte je für Hauptwohnsitz, vorzeitige Volksschule, medizinische Gründe und Entfernung, drei für die Gefährdung: 144 Eingaben) ist
`status` in 2 Fällen `Status.ausnahmeOffen`; in 1 davon (Entfernung gegeben) ist die Sicht `nein`, im anderen `offen`. Bestehende Ergebnisse ändern
sich nicht. Regel dazu: AGENTS.md 3.2.

**Annahmen:** (1) Kindergartenjahre werden mit dem Kalenderjahr bezeichnet, in dem sie im September
beginnen („Jahr 2026“ ist das Kindergartenjahr 2026/27); innerhalb des Jahres wird nicht auf den
ersten Montag im September oder den Beginn der Hauptferien geschaut. (2) Der fünfte Geburtstag ist
derselbe Monat und Tag fünf Jahre später; ein 29. Februar spielt keine Rolle, weil nur der 1.
September die Grenze ist. (3) Wer im Jahr schon schulpflichtig ist, wird nicht als verpflichtet
gerechnet. (4) Das Lebensjahr ist mit Beginn des Geburtstags vollendet (`Grundlagen/Lebensalter.lean`);
der Beginn der Schulpflicht folgt daraus nach `SchPflG/Schulpflicht.lean` (Annahme 2 dort).

## Nicht modelliert

* Ob das Kind den Hauptwohnsitz in Niederösterreich hat, ist ein Parameter (kein Melderecht).
* Die Gründe der Ausnahmen Z 2 bis 4 sind unbestimmte Begriffe („unzumutbare Belastung“, „nicht
  zugemutet“) und daher Parameter; der Feststellungsbescheid des Abs 4 (Frist ein Monat, abweichend
  von § 73 AVG) ist nur im Text, nicht als Ablauf modelliert.
* Die Information der Eltern 12 Monate vorher (Abs 1 Satz 3), Abs 7 (Aufgaben im Pflichtjahr),
  Abs 9 (Kinder mit Behinderung), Abs 10 (§ 19 nicht anzuwenden), die Meldung an die
  Hauptwohnsitzgemeinde und das Verzeichnis nach § 38 Abs 5.
* Die tagesgenauen Grenzen des Abs 1 Satz 2 (erster Montag, Beginn der Hauptferien).
* Die Gleichwertigkeitsprognose des Abs 8 (große Wahrscheinlichkeit) ist ein Parameter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19a Abs 1 bis 4, 8 NÖ KG 2006 | `pflichtjahre_ein_jahr`, `verpflichtet_vor_schulpflicht`, `ausnahme_verdraengt_pflicht`, `haeuslich_lage`, `status_wie_bisher`, `status_exakt` (Gefährdung oder Störung als Wertung, Ausgang `Status.ausnahmeOffen`), `verpflichtetW` (Sicht ohne Grund), `verpflichtetW_exakt`

namespace AustrianLawLean.NOeKGG.Pflichtjahr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der fünfte Geburtstag: derselbe Monat und Tag, fünf Jahre später (§ 19a Abs 1 Satz 1). Bei Geburt
    am 29. Februar ist das Ergebnis in Nichtschaltjahren kein gültiges Datum (29. 2.); für den einzigen
    Gebrauch hier, den Vergleich mit dem 1. September, macht das keinen Unterschied (Februar liegt
    davor). `Datum.geburtstag` würde auf den 28. 2. klemmen. -/
def fuenfterGeburtstag (geb : Datum) : Datum := ⟨geb.jahr + 5, geb.monat, geb.tag⟩

/-- § 19a Abs 1 Satz 1: Das Kind hat „bis inklusive 1. September des jeweiligen Jahres den 5.
    Geburtstag“, das heißt der fünfte Geburtstag liegt am oder vor dem 1. September des Jahres `y`. -/
def hatFuenftenBis (geb : Datum) (y : Nat) : Bool :=
  Datum.le (fuenfterGeburtstag geb) ⟨y, 9, 1⟩

/-- Das erste Kindergartenjahr (mit dem Jahr bezeichnet, in dem es im September beginnt), in dem das
    Kind nach § 19a Abs 1 Satz 1 den fünften Geburtstag „bis inklusive 1. September“ hat: bis
    einschließlich 1. September ist es das Jahr des fünften Geburtstags, sonst das Folgejahr. -/
def ersterPflichtjahr (geb : Datum) : Nat :=
  if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1) then geb.jahr + 5 else geb.jahr + 6

/-- Das Jahr, in dem die Schulpflicht beginnt (SchPflG § 2 Abs 1, aus `SchPflG.Schulpflicht`). -/
def schulbeginnJahr (geb : Datum) : Nat := (SchPflG.Schulpflicht.beginn geb).jahr

/-- Hilfssatz: Die Bedingung des Gesetzestextes ist gleichwertig damit, dass `y` nicht vor dem ersten
    Pflichtjahr liegt (für ein Datum mit Tag mindestens 1). -/
theorem hatFuenftenBis_iff (geb : Datum) (y : Nat) (ht : 1 ≤ geb.tag) :
    hatFuenftenBis geb y = true ↔ ersterPflichtjahr geb ≤ y := by
  unfold hatFuenftenBis fuenfterGeburtstag ersterPflichtjahr Datum.le
  split <;>
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] <;> omega

/-- Wie viele Kindergartenjahre liegen nach dem Modell zwischen dem ersten Pflichtjahr und dem
    Beginn der Schulpflicht (Annahme 3: Pflicht gilt bis zum Beginn der Schulpflicht)? -/
def pflichtjahre (geb : Datum) : Nat := schulbeginnJahr geb - ersterPflichtjahr geb

/-- Befund: Für jedes Geburtsdatum, auch den 1. September, liegt genau ein Kindergartenjahr vor dem
    Schulbeginn (mit der Lesart von SchPflG § 2 Abs 1 aus `SchPflG.Schulpflicht.beginn`). -/
theorem pflichtjahre_ein_jahr (geb : Datum) : pflichtjahre geb = 1 := by
  unfold pflichtjahre schulbeginnJahr ersterPflichtjahr SchPflG.Schulpflicht.beginn
  split <;> simp only <;> omega

/-! ## Ausnahmen (Abs 3) -/

/-- Die Ausnahmen von der Verpflichtung nach § 19a Abs 3. -/
inductive Ausnahme where
  /-- Z 1: vorzeitiger Besuch der Volksschule nach § 7 SchPflG. -/
  | vorzeitigeVolksschule
  /-- Z 2: medizinische Gründe, unzumutbare Belastung. -/
  | medizinisch
  /-- Z 3: Gefährdung anderer Kinder oder unzumutbare Störung des Kindergartenbetriebes. -/
  | gefaehrdungOderStoerung
  /-- Z 4: Besuch wegen der Entfernung nicht zumutbar. -/
  | entfernung
  deriving DecidableEq, Repr

/-- Abs 4: Für Z 2 bis 4 ist die Feststellung durch Bescheid vorgesehen; Z 1 ergibt sich aus dem
    Schulbesuch. -/
def Ausnahme.feststellungsbescheid : Ausnahme → Bool
  | .vorzeitigeVolksschule => false
  | _ => true

/-- Abs 4: Wer darf den Feststellungsbescheid beantragen? Die Eltern bei Z 2 bis 4, der
    Kindergartenerhalter nur bei Z 2 und 3 (Parameter `erhalter`: Antrag vom Erhalter). -/
def Ausnahme.antragsberechtigt (a : Ausnahme) (erhalter : Bool) : Bool :=
  match a with
  | .vorzeitigeVolksschule => false
  | .medizinisch => true
  | .gefaehrdungOderStoerung => true
  | .entfernung => !erhalter

/-- Ein Kind samt den Tatsachen für § 19a Abs 1 und 3 (Ausnahmen sind Parameter, siehe Dateikopf). Die Gefährdung oder Störung
    (Z 3) ist eine Wertung und steht auf `offen`. -/
structure Kind where
  geb : Datum
  /-- Abs 1: Hauptwohnsitz in Niederösterreich. -/
  hauptwohnsitzNoe : Bool := true
  /-- Z 1: besucht die Volksschule vorzeitig. -/
  vorzeitigVolksschule : Bool := false
  /-- Z 2: medizinische Gründe stehen entgegen. -/
  medizinisch : Bool := false
  /-- Z 3: Gefährdung anderer oder unzumutbare Störung des Kindergartenbetriebes. Eine Wertung (Prognose „befürchten lassen“,
      Zumutbarkeit), kein Faktum; Voreinstellung offen. -/
  gefaehrdung : Wertung := .offen
  /-- Z 4: Besuch wegen der Entfernung nicht zumutbar. -/
  entfernung : Bool := false
  deriving DecidableEq, Repr

/-- Die Lage eines Kindes im Kindergartenjahr `y`. -/
inductive Status where
  /-- Kein Hauptwohnsitz in Niederösterreich: § 19a erfasst das Kind nicht (ein anderes Land kann
      eine eigene Pflicht haben). -/
  | keinHauptwohnsitzNoe
  /-- Der fünfte Geburtstag liegt nach dem 1. September des Jahres: noch keine Pflicht. -/
  | nochNichtImPflichtalter
  /-- Das Kind ist im Jahr schon schulpflichtig (Annahme 3). -/
  | bereitsSchulpflichtig
  /-- Eine Ausnahme nach Abs 3 liegt vor. -/
  | ausgenommen (grund : Ausnahme)
  /-- Die Eltern müssen für den Kindergartenbesuch sorgen (Abs 1). -/
  | verpflichtet
  /-- Ob die Ausnahme der Z 3 (Gefährdung oder unzumutbare Störung) vorliegt, ist nicht entschieden (Wertung), und keine
      Ausnahme der Z 1 oder 2 steht fest: Mit `ja` ist das Kind ausgenommen, mit `nein` entscheidet Z 4, sonst ist es
      verpflichtet. Weder „verpflichtet“ noch „keine Pflicht“; wer den Status als Bool `status = .verpflichtet` weitergibt
      (etwa an `Strafe.beurteile`), darf dies bei `Status.ausnahmeOffen` nicht als „nicht verpflichtet“ lesen. Bewusst grob: Ist zugleich
      Z 4 gegeben, ist das Kind in beiden Verfeinerungen ausgenommen (Z 3 gegen Z 4), das Ergebnis bleibt `Status.ausnahmeOffen`, weil
      sich der Grund unterscheidet (die Sicht `verpflichtetW` sagt dort `nein`). -/
  | ausnahmeOffen
  deriving DecidableEq, Repr

/-- Die Ausnahme, die für das Kind **feststeht** (Reihenfolge Z 1 bis 4). `none` heißt nur: Keine Ausnahme steht fest; ob eine
    offene Wertung der Z 3 den Ausschlag gäbe, sagt `Kind.ausnahmeOffen`. Bei offener Gefährdung (Z 3) steht auch eine Ausnahme der
    Z 4 nicht fest, denn mit `ja` gälte Z 3, mit `nein` Z 4. -/
def Kind.ausnahme? (k : Kind) : Option Ausnahme :=
  if k.vorzeitigVolksschule then some .vorzeitigeVolksschule
  else if k.medizinisch then some .medizinisch
  else match k.gefaehrdung with
    | .ja => some .gefaehrdungOderStoerung
    | .offen => none
    | .nein => if k.entfernung then some .entfernung else none

/-- Offen, ob eine Ausnahme vorliegt: Keine Ausnahme der Z 1 oder 2 steht fest, und die Wertung der Z 3 ist offen. -/
def Kind.ausnahmeOffen (k : Kind) : Bool :=
  !k.vorzeitigVolksschule && !k.medizinisch && decide (k.gefaehrdung = .offen)

/-- Der Status eines Kindes im Pflichtalter nach den Ausnahmen des Abs 3: ausgenommen (feststehend), offen oder verpflichtet. -/
def Kind.ausnahmeStatus (k : Kind) : Status :=
  match k.ausnahme? with
  | some a => .ausgenommen a
  | none => if k.ausnahmeOffen then .ausnahmeOffen else .verpflichtet

/-- § 19a Abs 1 und 3: Die Lage des Kindes im Kindergartenjahr `y`. Bei offener Wertung der Z 3 (und ohne feststehende Ausnahme
    der Z 1 oder 2) ist der Status `Status.ausnahmeOffen`, nie `verpflichtet`. -/
def status (k : Kind) (y : Nat) : Status :=
  if k.hauptwohnsitzNoe = false then .keinHauptwohnsitzNoe
  else if schulbeginnJahr k.geb ≤ y then .bereitsSchulpflichtig
  else if y < ersterPflichtjahr k.geb then .nochNichtImPflichtalter
  else k.ausnahmeStatus

/-- Befund: Wer verpflichtet ist, ist im selben Jahr noch nicht schulpflichtig und hat den fünften
    Geburtstag bis zum 1. September erreicht. -/
theorem verpflichtet_vor_schulpflicht (k : Kind) (y : Nat) (ht : 1 ≤ k.geb.tag)
    (h : status k y = .verpflichtet) :
    y < schulbeginnJahr k.geb ∧ hatFuenftenBis k.geb y = true := by
  rw [hatFuenftenBis_iff _ _ ht]
  unfold status at h
  by_cases h1 : k.hauptwohnsitzNoe = false
  · simp [h1] at h
  by_cases h2 : schulbeginnJahr k.geb ≤ y
  · simp [h1, h2] at h
  by_cases h3 : y < ersterPflichtjahr k.geb
  · simp [h1, h2, h3] at h
  omega

/-- Befund: Liegt eine der Ausnahmen des Abs 3 vor, ist das Kind nie „verpflichtet“. -/
theorem ausnahme_verdraengt_pflicht (k : Kind) (y : Nat) (a : Ausnahme)
    (h : k.ausnahme? = some a) : status k y ≠ .verpflichtet := by
  unfold status
  intro hv
  by_cases h1 : k.hauptwohnsitzNoe = false
  · simp [h1] at hv
  by_cases h2 : schulbeginnJahr k.geb ≤ y
  · simp [h1, h2] at hv
  by_cases h3 : y < ersterPflichtjahr k.geb
  · simp [h1, h2, h3] at hv
  simp only [h1, h2, h3, ite_false, Kind.ausnahmeStatus, h] at hv
  cases hv

/-! ## Erfüllung der Pflicht (Abs 1, 2, 8) -/

/-- Wie die Eltern die Verpflichtung erfüllen (Abs 1 und 2). -/
inductive Erfuellung where
  /-- Kindergarten in Niederösterreich oder in einem anderen Bundesland (Abs 1). -/
  | kindergarten
  /-- Tagesbetreuungseinrichtung nach § 3 Abs 3 NÖ Kinderbetreuungsgesetz 1996 (Abs 2). -/
  | tagesbetreuungseinrichtung
  /-- Häusliche Erziehung oder Tagesmutter beziehungsweise Tagesvater (Abs 2 und 8). -/
  | haeuslichOderTagesmutter
  deriving DecidableEq, Repr

/-- Sachverhalt zu Abs 8 bei häuslicher Erziehung oder Tagesmutter. -/
structure Haeuslich where
  /-- Monat im Kalenderjahr vor dem Pflichtjahr, in dem die Anzeige bei der Landesregierung
      einging; `none` heißt nicht angezeigt. -/
  anzeigeMonat : Option Nat := none
  /-- Ein erhöhter Sprachförderbedarf wurde festgestellt (Abs 8: „insbesondere“). -/
  sprachfoerderbedarf : Bool := false
  /-- Die Erfüllung der Bildungsaufgaben und der Werteerziehung erscheint nicht gewährleistet
      (Abs 8: „insbesondere“). -/
  bildungNichtGewaehrleistet : Bool := false
  /-- Eine sonstige Prognose, dass die Aufgaben nach Abs 7 und § 3 nicht in mindestens gleicher
      Weise erfüllt werden (Parameter, Beurteilung der Landesregierung). -/
  sonstigePrognoseUngleichwertig : Bool := false
  deriving DecidableEq, Repr

/-- Die Lage bei häuslicher Erziehung oder Tagesmutter. -/
inductive Lage where
  /-- Die Pflicht wird so erfüllt (Abs 2); keine Vorschreibung. -/
  | zulaessig
  /-- Die Anzeige fehlt oder kam nach November: Verstoß gegen Abs 8 (strafbar nach § 37 Abs 2,
      siehe `NOeKGG/Strafe.lean`). -/
  | anzeigeFehlt
  /-- Die Landesregierung hat die Erfüllung nach Abs 1 oder 2 mit Bescheid vorzuschreiben
      (Abs 8 Satz 3). -/
  | vorschreibungDurchBescheid
  deriving DecidableEq, Repr

/-- Abs 8 Satz 3: Liegt große Wahrscheinlichkeit der Ungleichwertigkeit vor? Die beiden Fälle mit
    „insbesondere“ und die sonstige Prognose. -/
def ungleichwertig (h : Haeuslich) : Bool :=
  h.sprachfoerderbedarf || h.bildungNichtGewaehrleistet || h.sonstigePrognoseUngleichwertig

/-- Abs 8 Satz 1 und 2: Die Anzeige muss „spätestens im November“ vor Beginn des Pflichtjahres
    erfolgen. -/
def anzeigeRechtzeitig (h : Haeuslich) : Bool :=
  match h.anzeigeMonat with
  | some m => decide (m ≤ 11)
  | none => false

/-- Lage nach § 19a Abs 2 und 8: Ohne rechtzeitige Anzeige ist Abs 8 verletzt; mit Anzeige gilt die
    Vorschreibung bei Ungleichwertigkeit, sonst ist die Erfüllung zulässig. -/
def haeuslichLage (h : Haeuslich) : Lage :=
  if anzeigeRechtzeitig h then
    if ungleichwertig h then .vorschreibungDurchBescheid else .zulaessig
  else .anzeigeFehlt

/-- Befund: Jeder der drei Ungleichwertigkeitsgründe führt bei rechtzeitiger Anzeige für sich zur
    Vorschreibung; ohne rechtzeitige Anzeige bleibt es bei `anzeigeFehlt`. -/
theorem haeuslich_lage :
    haeuslichLage { anzeigeMonat := some 10 } = .zulaessig ∧
    haeuslichLage { anzeigeMonat := some 10, sprachfoerderbedarf := true } = .vorschreibungDurchBescheid ∧
    haeuslichLage { anzeigeMonat := some 10, bildungNichtGewaehrleistet := true }
      = .vorschreibungDurchBescheid ∧
    haeuslichLage { anzeigeMonat := some 11, sonstigePrognoseUngleichwertig := true }
      = .vorschreibungDurchBescheid ∧
    haeuslichLage { anzeigeMonat := some 12 } = .anzeigeFehlt ∧
    haeuslichLage { sprachfoerderbedarf := true } = .anzeigeFehlt := by
  decide

/-- Issue #80, Grenze beidseitig: Kind vom 31. August, 1. September und 2. September 2021. Die ersten beiden
    haben „bis inklusive 1. September“ 2026 den 5. Geburtstag (Pflichtjahr 2026, Schulbeginn 2027); das dritte
    erst 2027 (Schulbeginn 2028). -/
example :
    ersterPflichtjahr ⟨2021, 8, 31⟩ = 2026 ∧ ersterPflichtjahr ⟨2021, 9, 1⟩ = 2026 ∧
    ersterPflichtjahr ⟨2021, 9, 2⟩ = 2027 ∧
    schulbeginnJahr ⟨2021, 8, 31⟩ = 2027 ∧ schulbeginnJahr ⟨2021, 9, 1⟩ = 2027 ∧
    schulbeginnJahr ⟨2021, 9, 2⟩ = 2028 ∧
    hatFuenftenBis ⟨2021, 9, 1⟩ 2026 = true ∧ hatFuenftenBis ⟨2021, 9, 2⟩ 2026 = false := by
  decide

/-- Beispiele für den Status: Kind vom 15. März 2021 (Pflichtjahr 2026), vom 1. September 2021
    (Pflichtjahr 2026, Schulbeginn 2027) und vom 2. September 2021 (Pflichtjahr 2027). **Annahme:** Keine Gefährdung oder
    Störung (Z 3, eine Wertung): `gefaehrdung := .nein`; mit der Voreinstellung `offen` wäre der Status der verpflichtenden Jahre
    `Status.ausnahmeOffen` (siehe `status_offen_beispiele`). -/
example :
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } 2026 = .verpflichtet ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } 2025 = .nochNichtImPflichtalter ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } 2027 = .bereitsSchulpflichtig ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein, hauptwohnsitzNoe := false } 2026 = .keinHauptwohnsitzNoe ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein, entfernung := true } 2026 = .ausgenommen .entfernung ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein, vorzeitigVolksschule := true, medizinisch := true } 2026
      = .ausgenommen .vorzeitigeVolksschule ∧
    status { geb := ⟨2021, 9, 1⟩, gefaehrdung := .nein } 2026 = .verpflichtet ∧
    status { geb := ⟨2021, 9, 1⟩, gefaehrdung := .nein } 2027 = .bereitsSchulpflichtig ∧
    status { geb := ⟨2021, 9, 2⟩, gefaehrdung := .nein } 2026 = .nochNichtImPflichtalter ∧
    status { geb := ⟨2021, 9, 2⟩, gefaehrdung := .nein } 2027 = .verpflichtet ∧
    pflichtjahre ⟨2021, 3, 15⟩ = 1 ∧ pflichtjahre ⟨2021, 9, 1⟩ = 1 ∧ pflichtjahre ⟨2021, 9, 2⟩ = 1 := by
  decide

/-- Beispiele zu den Feststellungsbescheiden und zur Antragsberechtigung (Abs 4). -/
example :
    Ausnahme.feststellungsbescheid .vorzeitigeVolksschule = false ∧
    Ausnahme.feststellungsbescheid .medizinisch = true ∧
    Ausnahme.antragsberechtigt .gefaehrdungOderStoerung true = true ∧
    Ausnahme.antragsberechtigt .entfernung true = false ∧
    Ausnahme.antragsberechtigt .entfernung false = true := by
  decide

/-! ## Offene Wertung: Gefährdung oder unzumutbare Störung (§ 19a Abs 3 Z 3) -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `status` wie die frühere Bool-Fassung
    (`gefaehrdung : Bool`, `ja` als `true`): Ausnahmen in der Reihenfolge Z 1 bis 4. -/
theorem status_wie_bisher (k : Kind) (y : Nat) (h : k.gefaehrdung ≠ .offen) :
    status k y =
      if k.hauptwohnsitzNoe = false then .keinHauptwohnsitzNoe
      else if schulbeginnJahr k.geb ≤ y then .bereitsSchulpflichtig
      else if y < ersterPflichtjahr k.geb then .nochNichtImPflichtalter
      else if k.vorzeitigVolksschule then .ausgenommen .vorzeitigeVolksschule
      else if k.medizinisch then .ausgenommen .medizinisch
      else if k.gefaehrdung = .ja then .ausgenommen .gefaehrdungOderStoerung
      else if k.entfernung then .ausgenommen .entfernung
      else .verpflichtet := by
  unfold status Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
  cases hw : k.gefaehrdung <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals
    cases k.hauptwohnsitzNoe <;> cases k.vorzeitigVolksschule <;> cases k.medizinisch <;> cases k.entfernung <;>
      simp <;> split <;> simp

/-- **Satz (feststehend schlägt offen):** Kein Hauptwohnsitz, Schulpflicht, fehlendes Pflichtalter und eine feststehende Ausnahme der
    Z 1 oder 2 stehen vor der Wertung: Dort ist der Status nie `Status.ausnahmeOffen`, auch bei offener Gefährdung. Eine offene Wertung
    macht ein Kind nie zu einem `verpflichteten`. -/
theorem status_feststehend_schlaegt_offen (k : Kind) (y : Nat) :
    (k.hauptwohnsitzNoe = false → status k y = .keinHauptwohnsitzNoe) ∧
    (k.hauptwohnsitzNoe = true → schulbeginnJahr k.geb ≤ y → status k y = .bereitsSchulpflichtig) ∧
    (k.hauptwohnsitzNoe = true → ¬ schulbeginnJahr k.geb ≤ y → y < ersterPflichtjahr k.geb →
      status k y = .nochNichtImPflichtalter) ∧
    ((k.vorzeitigVolksschule = true ∨ k.medizinisch = true) → status k y ≠ .ausnahmeOffen) ∧
    (k.gefaehrdung = .offen → status k y ≠ .verpflichtet) := by
  refine ⟨fun h => by simp [status, h], fun h1 h2 => by simp [status, h1, h2],
    fun h1 h2 h3 => by simp [status, h1, h2, h3], fun h => ?_, fun h => ?_⟩
  · unfold status
    split <;> (try split) <;> (try split) <;> (try simp) <;>
      (unfold Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
       rcases h with h | h <;> cases hv : k.vorzeitigVolksschule <;> cases hm : k.medizinisch <;>
         cases hg : k.gefaehrdung <;> cases hn : k.entfernung <;> simp_all)
  · unfold status
    split <;> (try split) <;> (try split) <;> (try simp) <;>
      (unfold Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
       cases hv : k.vorzeitigVolksschule <;> cases hm : k.medizinisch <;> cases hn : k.entfernung <;> simp_all)

/-- Das Kind als Eingabe: `k'` verfeinert `k`, wenn es sich nur in der Wertung `gefaehrdung` unterscheidet und diese verfeinert;
    entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kind :=
  ⟨fun k k' => ∃ w, k' = { k with gefaehrdung := w } ∧ Wertung.Verfeinert k.gefaehrdung w,
   fun k => k.gefaehrdung ≠ .offen⟩

/-- Der Status als flacher Ergebnistyp mit dem Offen-Ausgang `Status.ausnahmeOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Status :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Status.ausnahmeOffen

/-- Die Wertung, an der `status` im Jahr `y` hängt: die Gefährdung (Z 3), sofern Hauptwohnsitz, Alter, Schulpflicht und die
    Ausnahmen Z 1 und 2 sie überhaupt zum Zuge kommen lassen (Kleene-`und` mit dieser Tatsache), sonst `nein`. -/
def gefaehrdungW (y : Nat) (k : Kind) : Wertung :=
  Wertung.und
    (Wertung.ofBool (k.hauptwohnsitzNoe && !decide (schulbeginnJahr k.geb ≤ y) && !decide (y < ersterPflichtjahr k.geb) &&
      !k.vorzeitigVolksschule && !k.medizinisch))
    k.gefaehrdung

/-- Hilfssatz: Die Wertung `gefaehrdungW` ist monoton und exakt (aus den Kombinatoren: `Exakt.ofBool_und`, `exakt_wertung`,
    `Exakt.zerlegt`). -/
private theorem gefaehrdungW_monoton_exakt (y : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (gefaehrdungW y) ∧ Grundlagen.WertungSchnittstelle.Exakt (gefaehrdungW y) := by
  have hfix : ∀ k k' : Kind, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k' →
      (fun c => Wertung.und (Wertung.ofBool (k'.hauptwohnsitzNoe && !decide (schulbeginnJahr k'.geb ≤ y) &&
        !decide (y < ersterPflichtjahr k'.geb) && !k'.vorzeitigVolksschule && !k'.medizinisch)) c) =
      (fun c => Wertung.und (Wertung.ofBool (k.hauptwohnsitzNoe && !decide (schulbeginnJahr k.geb ≤ y) &&
        !decide (y < ersterPflichtjahr k.geb) && !k.vorzeitigVolksschule && !k.medizinisch)) c) := by
    rintro k _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (k : Kind) (c : Wertung) => Wertung.und (Wertung.ofBool (k.hauptwohnsitzNoe &&
        !decide (schulbeginnJahr k.geb ≤ y) && !decide (y < ersterPflichtjahr k.geb) && !k.vorzeitigVolksschule &&
        !k.medizinisch)) c)
      (r := fun (k : Kind) => k.gefaehrdung)
      (fun k c c' h => Wertung.und_mono (Wertung.verfeinert_refl _) h) hfix
      (by rintro k _ ⟨w, rfl, hw⟩; exact hw),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (k : Kind) (c : Wertung) => Wertung.und (Wertung.ofBool (k.hauptwohnsitzNoe &&
        !decide (schulbeginnJahr k.geb ≤ y) && !decide (y < ersterPflichtjahr k.geb) && !k.vorzeitigVolksschule &&
        !k.medizinisch)) c)
      (r := fun (k : Kind) => k.gefaehrdung)
      (fun k => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung)
      hfix (fun k c h => ⟨{ k with gefaehrdung := c }, ⟨c, rfl, h⟩, rfl⟩)⟩

/-- **Satz (Monotonie und Exaktheit, `status`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich der Status:
    `Status.ausnahmeOffen` darf sich entscheiden, Entschiedenes bleibt. Und der Status ist genau dann `Status.ausnahmeOffen`, wenn zwei
    Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): mit `ja` ist das Kind
    ausgenommen (Z 3), mit `nein` nie nach Z 3. Der Beweis folgt aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem status_monoton_exakt (y : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun k : Kind => status k y) ∧
      Grundlagen.WertungSchnittstelle.Exakt (fun k : Kind => status k y) := by
  obtain ⟨hm, he⟩ := gefaehrdungW_monoton_exakt y
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Status.ausnahmeOffen (gefaehrdungW y)
    (fun _ => .ausgenommen .gefaehrdungOderStoerung)
    (fun k => status { k with gefaehrdung := .nein } y)
    (fun k => by
      unfold gefaehrdungW status Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
      cases hh : k.hauptwohnsitzNoe <;> cases hv : k.vorzeitigVolksschule <;> cases hm : k.medizinisch <;>
        cases hg : k.gefaehrdung <;> cases hn : k.entfernung <;>
        by_cases h2 : schulbeginnJahr k.geb ≤ y <;> by_cases h3 : y < ersterPflichtjahr k.geb <;>
        simp [Wertung.und, Wertung.ofBool, h2, h3])
    hm he (fun _ _ _ => rfl) (by rintro k _ ⟨w, rfl, _⟩; rfl)
    (fun _ => by simp)
    (fun k => by
      unfold status Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
      simp only [ne_eq]
      repeat' split
      all_goals first | (intro h; cases h; done) | simp_all)
    (fun k h => by
      unfold gefaehrdungW at h
      unfold status Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
      cases hh : k.hauptwohnsitzNoe <;> cases hv : k.vorzeitigVolksschule <;> cases hm : k.medizinisch <;>
        cases hg : k.gefaehrdung <;> cases hn : k.entfernung <;>
        by_cases h2 : schulbeginnJahr k.geb ≤ y <;> by_cases h3 : y < ersterPflichtjahr k.geb <;>
        simp_all [Wertung.und, Wertung.ofBool] <;> (try split) <;> (try split) <;> first | omega | simp)

/-- **Satz (Monotonie, `status`):** Aus `status_monoton_exakt`. -/
theorem status_monoton (y : Nat) : Grundlagen.WertungSchnittstelle.Monoton (fun k : Kind => status k y) :=
  (status_monoton_exakt y).1

/-- **Satz (Exaktheit, `status`):** Aus `status_monoton_exakt`. -/
theorem status_exakt (y : Nat) : Grundlagen.WertungSchnittstelle.Exakt (fun k : Kind => status k y) :=
  (status_monoton_exakt y).2

/-- **Satz (Vollständigkeit, `status`, Schnittstelle):** Ist die Wertung entschieden, ist der Status nie `Status.ausnahmeOffen`. -/
theorem status_vollstaendig (y : Nat) : Grundlagen.WertungSchnittstelle.Vollstaendig (fun k : Kind => status k y) :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro k _ hk ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw hk])
    (status_exakt y)

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Kind` (`status_vollstaendig`). -/
example :
    let k : Kind := { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden k ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (status k 2026) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } : Kind) := by
    intro h; cases h
  exact ⟨h, status_vollstaendig 2026 _ h⟩

/-- **Beispiel (offene Wertung, AP 209c):** Bei der Voreinstellung (Gefährdung offen) ist ein Kind im Pflichtjahr weder
    „verpflichtet“ noch ausgenommen (`Status.ausnahmeOffen`). Mit `nein` ist es verpflichtet, mit `ja` nach Z 3 ausgenommen. Gilt zugleich
    Z 4 (Entfernung), bleibt es bei der offenen Wertung (Z 3 gegen Z 4). Feststehendes schlägt Offenes: kein Hauptwohnsitz, noch nicht
    im Pflichtalter, schon schulpflichtig, vorzeitiger Volksschulbesuch oder medizinische Gründe (Z 1, Z 2). -/
theorem status_offen_beispiele :
    ({ geb := ⟨2021, 3, 15⟩ } : Kind).gefaehrdung = .offen ∧
    status { geb := ⟨2021, 3, 15⟩ } 2026 = .ausnahmeOffen ∧
    status { geb := ⟨2021, 9, 2⟩ } 2027 = .ausnahmeOffen ∧
    status { geb := ⟨2021, 3, 15⟩, entfernung := true } 2026 = .ausnahmeOffen ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } 2026 = .verpflichtet ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .ja } 2026 = .ausgenommen .gefaehrdungOderStoerung ∧
    status { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein, entfernung := true } 2026 = .ausgenommen .entfernung ∧
    status { geb := ⟨2021, 3, 15⟩, hauptwohnsitzNoe := false } 2026 = .keinHauptwohnsitzNoe ∧
    status { geb := ⟨2021, 3, 15⟩ } 2025 = .nochNichtImPflichtalter ∧
    status { geb := ⟨2021, 3, 15⟩ } 2027 = .bereitsSchulpflichtig ∧
    status { geb := ⟨2021, 3, 15⟩, vorzeitigVolksschule := true } 2026 = .ausgenommen .vorzeitigeVolksschule ∧
    status { geb := ⟨2021, 3, 15⟩, medizinisch := true } 2026 = .ausgenommen .medizinisch := by
  decide

/-- **Beispiel (`Kind.ausnahmeOffen` allein, Review AP 209c):** Die Hilfsfunktion ist nur bei offener Gefährdung und ohne feststehende
    Ausnahme der Z 1 oder 2 wahr; eine Entfernung (Z 4) ändert daran nichts. Im `status` kommt sie erst nach `Kind.ausnahme?` zum Zug,
    daher sind die Bedingungen zu Z 1 und Z 2 dort allein nicht zu sehen. -/
example :
    Kind.ausnahmeOffen { geb := ⟨2021, 3, 15⟩ } = true ∧
    Kind.ausnahmeOffen { geb := ⟨2021, 3, 15⟩, entfernung := true } = true ∧
    Kind.ausnahmeOffen { geb := ⟨2021, 3, 15⟩, gefaehrdung := .ja } = false ∧
    Kind.ausnahmeOffen { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } = false ∧
    Kind.ausnahmeOffen { geb := ⟨2021, 3, 15⟩, vorzeitigVolksschule := true } = false ∧
    Kind.ausnahmeOffen { geb := ⟨2021, 3, 15⟩, medizinisch := true } = false := by
  decide

/-! ## Sicht ohne Grund: Ist das Kind verpflichtet? (Paket F2, Bericht A1) -/

/-- Hilfsdefinition: Die feststehenden Tatsachen, unter denen das Kind im Jahr `y` überhaupt verpflichtet sein kann: Hauptwohnsitz,
    im Pflichtalter, noch nicht schulpflichtig, weder Z 1 noch Z 2 noch Z 4 (Entfernung). Eine Tatsache des Kindes, unabhängig von
    der Wertung der Z 3. -/
def verpflichtbar (y : Nat) (k : Kind) : Bool :=
  k.hauptwohnsitzNoe && !decide (schulbeginnJahr k.geb ≤ y) && !decide (y < ersterPflichtjahr k.geb) &&
    !k.vorzeitigVolksschule && !k.medizinisch && !k.entfernung

/-- **Sicht `…W` neben `status` (Paket F2):** Ist das Kind im Kindergartenjahr `y` zum Kindergartenbesuch verpflichtet (§ 19a Abs 1 und 3)?
    `ja` genau bei `Status.verpflichtet`, `nein` bei jedem entschiedenen Status außer `verpflichtet` und auch bei
    `Status.ausnahmeOffen`, wenn Z 4 (Entfernung) feststeht (in beiden Verfeinerungen der Wertung der Z 3 ausgenommen), `offen` nur, wenn die
    Antwort an der Gefährdung (Z 3) hängt. Ändert kein bestehendes Ergebnis; Kleene-`und` aus der festen Tatsache `verpflichtbar` und
    der Verneinung der Wertung. -/
def verpflichtetW (y : Nat) (k : Kind) : Wertung :=
  Wertung.und (Wertung.ofBool (verpflichtbar y k)) (Wertung.nicht k.gefaehrdung)

/-- **Satz (Sicht und Status):** `verpflichtetW` ist `ja` genau dann, wenn der Status `verpflichtet` ist. -/
theorem verpflichtetW_ja_gdw (y : Nat) (k : Kind) : verpflichtetW y k = .ja ↔ status k y = .verpflichtet := by
  unfold verpflichtetW verpflichtbar status Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
  cases hh : k.hauptwohnsitzNoe <;> cases hv : k.vorzeitigVolksschule <;> cases hm : k.medizinisch <;>
    cases hg : k.gefaehrdung <;> cases hn : k.entfernung <;>
    by_cases h2 : schulbeginnJahr k.geb ≤ y <;> by_cases h3 : y < ersterPflichtjahr k.geb <;>
    simp [Wertung.und, Wertung.ofBool, Wertung.nicht, h2, h3]

/-- **Satz (die Sicht ist nie gröber als der Status):** Ist `verpflichtetW` offen, ist der Status `Status.ausnahmeOffen`. Wo der Status
    entschieden ist, ist also auch die Sicht entschieden (`ja` genau bei `verpflichtet`, nach `verpflichtetW_ja_gdw`). -/
theorem verpflichtetW_offen_dann_ausnahmeOffen (y : Nat) (k : Kind) (h : verpflichtetW y k = .offen) :
    status k y = .ausnahmeOffen := by
  revert h
  unfold verpflichtetW verpflichtbar status Kind.ausnahmeStatus Kind.ausnahme? Kind.ausnahmeOffen
  cases hh : k.hauptwohnsitzNoe <;> cases hv : k.vorzeitigVolksschule <;> cases hm : k.medizinisch <;>
    cases hg : k.gefaehrdung <;> cases hn : k.entfernung <;>
    by_cases h2 : schulbeginnJahr k.geb ≤ y <;> by_cases h3 : y < ersterPflichtjahr k.geb <;>
    simp [Wertung.und, Wertung.ofBool, Wertung.nicht, h2, h3]

/-- **Satz (Monotonie und Exaktheit, `verpflichtetW`, Schnittstelle):** Entscheidet man die Gefährdung, verfeinert sich die Sicht, und
    sie ist genau dann offen, wenn zwei Verfeinerungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). Aus
    `Monoton.ofBool_und_fest`, `Exakt.ofBool_und_fest` und `Exakt.nicht`: Die Wertung geht höchstens einmal ein. -/
theorem verpflichtetW_monoton_exakt (y : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (verpflichtetW y) ∧ Grundlagen.WertungSchnittstelle.Exakt (verpflichtetW y) := by
  have hb : ∀ k k' : Kind, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k' →
      verpflichtbar y k' = verpflichtbar y k := by
    rintro k _ ⟨w, rfl, _⟩; rfl
  have hm : Grundlagen.WertungSchnittstelle.Monoton (fun k : Kind => Wertung.nicht k.gefaehrdung) := by
    rintro k _ ⟨w, rfl, hw⟩; exact Wertung.nicht_mono hw
  have he : Grundlagen.WertungSchnittstelle.Exakt (fun k : Kind => Wertung.nicht k.gefaehrdung) :=
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt (g := fun (_ : Kind) (c : Wertung) => Wertung.nicht c)
      (r := fun (k : Kind) => k.gefaehrdung) (fun _ => Grundlagen.WertungSchnittstelle.Exakt.nicht
        Grundlagen.WertungSchnittstelle.exakt_wertung) (fun _ _ _ => rfl)
      (fun k c h => ⟨{ k with gefaehrdung := c }, ⟨c, rfl, h⟩, rfl⟩)
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (verpflichtbar y) hb hm,
    Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (verpflichtbar y) hb he⟩

/-- **Satz (Monotonie, `verpflichtetW`):** Aus `verpflichtetW_monoton_exakt`. -/
theorem verpflichtetW_monoton (y : Nat) : Grundlagen.WertungSchnittstelle.Monoton (verpflichtetW y) :=
  (verpflichtetW_monoton_exakt y).1

/-- **Satz (Exaktheit, `verpflichtetW`):** Aus `verpflichtetW_monoton_exakt`. -/
theorem verpflichtetW_exakt (y : Nat) : Grundlagen.WertungSchnittstelle.Exakt (verpflichtetW y) :=
  (verpflichtetW_monoton_exakt y).2

/-- **Beispiel (Sicht `verpflichtetW`, jeder Ausgang):** Kind vom 15. März 2021 im Jahr 2026: Mit `nein` bei der Gefährdung ist es
    `ja`, mit `ja` `nein`, mit der Voreinstellung (offen) `offen`, wie `status`. Bei offener Gefährdung und gegebener Entfernung ist
    `status` `Status.ausnahmeOffen`, die Sicht aber `nein` (in beiden Verfeinerungen ist das Kind nicht verpflichtet: Z 3 gegen Z 4).
    Feststehendes: kein Hauptwohnsitz, noch nicht im Pflichtalter, schon schulpflichtig, Z 1, Z 2: `nein`. -/
theorem verpflichtetW_beispiele :
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein } = .ja ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, gefaehrdung := .ja } = .nein ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩ } = .offen ∧
    status { geb := ⟨2021, 3, 15⟩, entfernung := true } 2026 = .ausnahmeOffen ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, entfernung := true } = .nein ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, gefaehrdung := .nein, entfernung := true } = .nein ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, hauptwohnsitzNoe := false } = .nein ∧
    verpflichtetW 2025 { geb := ⟨2021, 3, 15⟩ } = .nein ∧
    verpflichtetW 2027 { geb := ⟨2021, 3, 15⟩ } = .nein ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, vorzeitigVolksschule := true } = .nein ∧
    verpflichtetW 2026 { geb := ⟨2021, 3, 15⟩, medizinisch := true } = .nein := by
  decide

end AustrianLawLean.NOeKGG.Pflichtjahr
