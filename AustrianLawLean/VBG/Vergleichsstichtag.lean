import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Bundes: Überleitung 2015, Neufestsetzung, Vergleichsstichtag, Freizügigkeit (§§ 93, 94, 94a bis 94e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 93 (`NOR12116859`), § 94 (`NOR12116860`), § 94a (`NOR40265692`), § 94b (`NOR40274570`), § 94c (`NOR40274621`), § 94d (`NOR40274451`),
§ 94e (`NOR40230552`), § 100 Abs 100 Z 1 (`NOR40277177`). Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete); §§ 93, 94 für das
Schema K.

Das Gehaltsgesetz (§§ 169c bis 169e GehG) ist hier noch nicht formalisiert; Überleitungsbetrag, Besoldungsdienstalter und Einstufungen sind Eingaben.

Zitate:
* **§ 93 Satz 3 VBG:** „Die Überleitung wird mit dem auf die Abgabe der Erklärung folgenden Monatsersten wirksam.“
* **§ 94e VBG (Auszug):** „für die Dauer von acht Jahren ab dieser Betrauung bzw. Zuordnung, längstens bis 31. Dezember 2026 nicht anzuwenden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, Rechtssätze): `"VBG §93"`, `"VBG §94a"`, `"VBG §94c"`, `"VBG §94e"` je 0
Treffer; `"VBG §94b"` und `"VBG §94d"` je 1. VwGH, VfGH und Entscheidungstexte nicht abgefragt.
* **OGH RS0133542 (9 ObA 120/20t u. a., 29. April 2021), zu § 94b Abs 3 (Fassung 2019):** »Die Neufestsetzung der besoldungsrechtlichen Stellung gemäß § 94b Abs 3 VBG idF der 2. Dienstrechtsnovelle 2019, BGBl I 2019/58, hat auch dann im Rahmen des anhängigen Verfahrens (hier: Feststellung eines altersdiskriminierungsfrei zu ermittelnden Entgeltanspruchs) zu erfolgen, wenn sie unstrittig ist.« Das Modell folgt in `neufestsetzung`.
* **OGH RS0134861 (9 ObA 110/23a, 23. Juli 2024), zu § 26 Abs 2 Z 1a und § 94d Abs 1:** »Bei Verwendung als Vertragslehrperson sind die für das Besoldungsdienstalter anrechenbaren Vordienstzeiten nach § 26 Abs 2 Z 1a lit b VBG zu ermitteln.« Welche Zeiten gleichwertig sind, entscheidet die aufrufende Stelle.

## Spannungen

* **§ 94b Abs 1:** Z 4 ist aufgehoben; Abs 2 nennt nur Z 2 und 3.

## Befunde

* Die Sonderwahrung für Vertragsbedienstete der Landesschulräte bei niedrigerer Bewertung ist seit 1. Jänner 2027 ausgelaufen (`vbg_lalt_bildungsdirektion_ab_2027_ausgelaufen`).

## Annahmen

* Die Frist des § 94b Abs 7 zählt nach Monaten; ob sich ein Ende am Wochenende oder Feiertag nach § 33 Abs 2 AVG verschiebt, ist offen.
* Zeiten in Tagen; bei 42,86 % werden Ab- und Aufrunden angegeben.

## Nicht modelliert

* @nicht-modelliert p93/t1/satz2: Einreihungserfordernisse nach § 60 VBG (anderes Paket); die Gruppe ist Eingabe.
* @nicht-modelliert p94/abs2/satz1, p94/abs2/z1, p94/abs2/z2, p94/abs3, p94/abs4/satz1, p94/abs4/satz2, p94/abs4/satz3, p94/abs4/satz4: Absehen von der Sonderausbildung nur bei Betrauung bis 31. Dezember 1995 samt Nachholfrist von drei Jahren; die Frist ist abgelaufen, die Zuordnung ist Teil der heutigen Einstufung.
* @nicht-modelliert p94a/abs1/satz1: Überleitung durch sinngemäße Anwendung der §§ 169c bis 169e GehG (nicht formalisiert), dazu die Anmerkung zum aufgehobenen Abs 2.
* @nicht-modelliert p94a/abs1/z1, p94a/abs1/z1a, p94a/abs1/z2, p94a/abs1/z3, p94a/abs1/z4, p94a/abs1/z5, p94a/abs1/z6, p94a/abs1/z7, p94a/abs1/z8, p94a/abs1/z9, p94a/abs1/z10, p94a/abs1/z11, p94a/abs1/z12, p94a/abs1/z13, p94a/abs1/z14, p94a/abs1/s1: Wortersetzungen für die sinngemäße Anwendung der §§ 169c bis 169e GehG; diese sind nicht formalisiert, die Überleitung selbst rechnet das Modell nicht.
* @nicht-modelliert p94a/abs1/z15/satz1, p94a/abs1/z15/lita, p94a/abs1/z15/litb, p94a/abs1/z15/litc/satz1, p94a/abs1/z15/litc/litaa, p94a/abs1/z15/litc/litbb, p94a/abs1/z15/litc/litcc, p94a/abs1/z15/litc/litdd, p94a/abs1/z15/litc/litee, p94a/abs1/z15/litd/satz1, p94a/abs1/z15/litd/litaa, p94a/abs1/z15/litd/litbb, p94a/abs1/z15/litd/litcc, p94a/abs1/z15/s1: Zuordnung der Gruppen zu den Ziffern des § 169c Abs 6b GehG, ebenfalls nur mit dem Gehaltsgesetz rechenbar.
* @nicht-modelliert p94a/abs3/satz2: Bemessung der sondervertraglichen Entlohnung nach § 169c GehG ab 1. März 2015; Gehaltsgesetz nicht formalisiert.
* @nicht-modelliert p94a/abs5/satz1, p94a/abs5/satz2: Ermittlung des Überleitungsmonats nach Ende eines Sondervertrags, nur mit § 169c GehG rechenbar; Folge: das Besoldungsdienstalter nach Sondervertrag ist Eingabe.
* @nicht-modelliert p94a/abs6/satz1, p94a/abs6/satz2: Überleitung nach Bemessung nach § 72 in der Fassung bis Ende 2022; nur mit § 169c GehG rechenbar.
* @nicht-modelliert p94b/abs2/satz2, p94b/abs2/satz3: Zuständige Personalstelle bei Ausgeschiedenen; Zuständigkeitsregel ohne eigene Rechtsfolge für den Anspruch.
* @nicht-modelliert p94b/abs3/satz2: Beurteilung als Vorfrage nach Maßgabe des Abs 6, Verfahrensregel ohne eigenen Betrag.
* @nicht-modelliert p94b/abs5/satz1, p94b/abs5/z1, p94b/abs5/z2, p94b/abs5/s1/satz1, p94b/abs5/s1/satz2: Feststellung der Einstufung bei nicht Übergeleiteten; braucht die Einstufungsregeln vor 2015, die nicht formalisiert sind, und betrifft anhängige Verfahren von 2019.
* @nicht-modelliert p94b/abs6/satz1, p94b/abs6/z1, p94b/abs6/z2, p94b/abs6a/satz1, p94b/abs6a/satz2: Nachzahlungsbemessung und Wahrungszulagen mit den Regeln der §§ 19 (Fassung 2015) und 169c GehG; die Nachzahlung ab 1. Mai 2016 ist in `nachzahlungAbMai2016`, die Bemessung nicht.
* @nicht-modelliert p94b/abs7/satz2: Verweis auf § 26 Abs 5 dritter Satz und Abs 6a (gerechnet in `VBG.Besoldungsdienstalter`), hier keine eigene Rechnung.
* @nicht-modelliert p94b/abs8/z1, p94b/abs8/z2, p94b/abs8/satz1, p94b/abs8/s1/satz1, p94b/abs8/s1/satz2: Abänderungsantrag bis 31. Dezember 2021; abgelaufen (Satz 3 in `zeitenBeruecksichtigbar`).
* @nicht-modelliert p94b/abs9, p94b/abs9a/satz1, p94b/abs9a/z1, p94b/abs9a/z2, p94b/abs9a/s1: Neuerliche Festsetzung durch die Dienststelle für bereits bis zu den Novellen 2023 und 2025 Festgesetzte; dieselben Rechnungen wie in Abs 4, Auslöser und Nachzahlung sind Verfahrensfragen.
* @nicht-modelliert p94b/abs10/z1, p94b/abs10/z2, p94b/abs10/s1, p94b/abs10/satz2: Wie das bereits erreichte Besoldungsdienstalter zu bestimmen ist, ist Eingabe (`ergaenzungszulage94b`).
* @nicht-modelliert p94c/abs2/satz1, p94c/abs2/z1, p94c/abs2/z2, p94c/abs2/z3, p94c/abs2/z4, p94c/abs2/z5, p94c/abs2/s1: Welche Fassungen des Vorrückungsstichtagsrechts maßgeblich sind; diese alten Fassungen sind nicht formalisiert.
* @nicht-modelliert p94c/abs1: Bildung des Vergleichsstichtags durch Voranstellen der Zeiten; Rechenschritt über die nicht formalisierten alten Regeln.
* @nicht-modelliert p94c/abs4/satz2: Anmerkung zu aufgehobenen Absätzen.
* @nicht-modelliert p94d/abs1/s1/satz2: Verweis auf § 26 Abs 5 dritter Satz und Abs 6a, dort gerechnet (`VBG.Besoldungsdienstalter`).
* @nicht-modelliert p94d/abs2/satz3: Anmerkung zum aufgehobenen Abs 3.
* @nicht-modelliert p94d/abs4/satz2: Wirkung der Zeiten beim Überstellungsverlust, ohne eigene Rechnung.

## Mutation

206 Mutanten, 199 gültig, 196 getötet, 3 überlebt; 7 ungültig. Alle drei sind gleichwertig: in `wirksamAb` wird der Tag des
Zwischendatums verworfen (zwei Mutanten), in `sonstigeAnrechnung` sind die Reste modulo 10 000 gerade, `+ 9998` rundet wie `+ 9999`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 93, 94, 94a bis 94e VBG (Überleitung K, Bundesbesoldungsreform, Vergleichsstichtag, Freizügigkeit) | `vbg_lalt_bildungsdirektion_ab_2027_ausgelaufen`, `vbg_lalt_anfangstermin_jahresende_ins_naechste`

namespace AustrianLawLean.VBG.Vergleichsstichtag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Überleitung in das Schema K und Sonderausbildung (§§ 93, 94) -/

/-- § 93 Satz 1: Wer die Erfordernisse des § 59 (allenfalls mit § 231b BDG) erfüllt, kann durch schriftliche Erklärung die Überleitung in K
    bewirken. @key p93/t1/satz1 -/
def ueberleitungK (erfordernisseP59 schriftlicheErklaerung : Bool) : Bool := erfordernisseP59 && schriftlicheErklaerung

/-- § 93 Satz 3: Wirksam mit dem auf die Abgabe folgenden Monatsersten. @key p93/t1/satz3 -/
def wirksamAb (abgabe : Datum) : Datum := let n := Datum.plusMonate ⟨abgabe.jahr, abgabe.monat, 1⟩ 1; ⟨n.jahr, n.monat, 1⟩

/-- § 94 Abs 1: Wer mit 1. Jänner 1991 in K eingereiht wurde, ist bei sonst erfüllten Erfordernissen auch ohne die Sonderausbildung nach § 57b
    Krankenpflegegesetz in k 1 oder k 3 einzureihen und danach so zu behandeln, als hätte er sie. @key p94/abs1/satz1 @key p94/abs1/satz2 -/
def giltAlsAusgebildet (einreihungMit1Jaenner1991 sonstigeErfordernisse : Bool) : Wertung :=
  if einreihungMit1Jaenner1991 && sonstigeErfordernisse then .ja else .offen

example : ueberleitungK true true = true ∧ ueberleitungK true false = false ∧ ueberleitungK false true = false ∧
    wirksamAb ⟨2027, 1, 1⟩ = ⟨2027, 2, 1⟩ ∧ wirksamAb ⟨2027, 1, 31⟩ = ⟨2027, 2, 1⟩ ∧ wirksamAb ⟨2027, 12, 15⟩ = ⟨2028, 1, 1⟩ ∧
    giltAlsAusgebildet true true = .ja ∧ giltAlsAusgebildet true false = .offen ∧ giltAlsAusgebildet false true = .offen := by decide

/-! ## Überleitung 2015 (§ 94a) -/

/-- Die Entlohnungsgruppen der Tabelle des § 94a Abs 1 Z 16 (Wahrung des Vorrückungstermins). -/
inductive Wahrungsgruppe
  | v1 | k1k2 | l1ph2L2aPh3 | v2L2b1K3K4 | uebrige
  deriving DecidableEq, Repr

/-- § 94a Abs 1 Z 16: Mindest-Entlohnungsstufe (Fassung bis 11. Februar 2015), die der Überleitungsbetrag erreichen muss (`none`: keine
    Voraussetzung), und Monate nach dem bisherigen Vorrückungstermin, bis zu denen der Termin gewahrt ist. @key p94a/abs1/z16 -/
def wahrung : Wahrungsgruppe → Option Nat × Nat
  | .v1 => (some 4, 6)
  | .k1k2 => (some 3, 6)
  | .l1ph2L2aPh3 => (some 2, 6)
  | .v2L2b1K3K4 => (none, 18)
  | .uebrige => (none, 12)

/-- § 94a Abs 3 Satz 1: Bei Sondervertrag in einer erfassten Gruppe (ohne fixes Monatsentgelt) ist der Überleitungsbetrag das volle
    Monatsentgelt, das dem sondervertraglichen Entgelt zugrunde lag. @key p94a/abs3/satz1 -/
def ueberleitungsbetragSondervertrag (sondervertrag erfassteGruppe fixesMonatsentgelt : Bool) (volleGrundlage : Nat) : Option Nat :=
  if sondervertrag && erfassteGruppe && !fixesMonatsentgelt then some volleGrundlage else none

/-- § 94a Abs 4: Endet der Sondervertrag und bleibt die Person im Dienststand, ohne dass vorher ein Vorrückungsstichtag festgesetzt war, wird das
    Besoldungsdienstalter wie bei erstmaliger Begründung festgesetzt (§ 26). Nur, wenn für das Sonderentgelt ein abweichender Stichtag oder eine
    abweichende Einstufung maßgebend war. @key p94a/abs4 -/
def festsetzungNach26 (abweichendFuerSonderentgelt vorherKeinStichtag sondervertragEndetImDienst : Bool) : Wertung :=
  if abweichendFuerSonderentgelt && vorherKeinStichtag && sondervertragEndetImDienst then .ja else .offen

example : wahrung .v1 = (some 4, 6) ∧ wahrung .k1k2 = (some 3, 6) ∧ wahrung .l1ph2L2aPh3 = (some 2, 6) ∧ wahrung .v2L2b1K3K4 = (none, 18) ∧
    wahrung .uebrige = (none, 12) ∧ ueberleitungsbetragSondervertrag true true false 500000 = some 500000 ∧
    ueberleitungsbetragSondervertrag false true false 500000 = none ∧ ueberleitungsbetragSondervertrag true false false 500000 = none ∧
    ueberleitungsbetragSondervertrag true true true 500000 = none ∧ festsetzungNach26 true true true = .ja ∧
    festsetzungNach26 false true true = .offen ∧ festsetzungNach26 true false true = .offen ∧ festsetzungNach26 true true false = .offen := by decide

/-! ## Neufestsetzung (§ 94b) -/

/-- Wie die Neufestsetzung erfolgt. -/
inductive Weg
  | vonAmtsWegen | aufAntrag | imAnhaengigenVerfahren | keine
  deriving DecidableEq, Repr

/-- § 94b Abs 1 bis 3: Neufestsetzung der besoldungsrechtlichen Stellung. `aufrechtAmKundmachungstag`: Dienstverhältnis am Tag der Kundmachung
    der 2. Dienstrechts-Novelle 2019 (BGBl. I Nr. 58/2019) aufrecht; `uebergeleitet`: nach § 94a Abs 1 mit § 169c Abs 1 GehG; `ohneJugendzeiten`:
    erstmalige Festsetzung des Vorrückungsstichtags unter Ausschluss der Zeiten vor dem 18. Lebensjahr; `verfahrenAnhaengig`: Verfahren an
    diesem Tag mit dieser Hauptfrage (nur für Personen nach Z 3). Fehlt eine Voraussetzung der Z 2 oder 3, folgt aus diesem Absatz nichts.
    @key p94b/abs1/satz1 @key p94b/abs1/z1 @key p94b/abs1/z2 @key p94b/abs1/z3 @key p94b/abs1/s1 @key p94b/abs2/satz1 @key p94b/abs3/satz1 -/
def neufestsetzung (aufrechtAmKundmachungstag uebergeleitet ohneJugendzeiten verfahrenAnhaengig : Bool) : Weg :=
  if verfahrenAnhaengig && ohneJugendzeiten then .imAnhaengigenVerfahren
  else if uebergeleitet && ohneJugendzeiten then (if aufrechtAmKundmachungstag then .vonAmtsWegen else .aufAntrag)
  else .keine

example : neufestsetzung true true true false = .vonAmtsWegen ∧ neufestsetzung false true true false = .aufAntrag ∧
    neufestsetzung true false true false = .keine ∧ neufestsetzung true true false false = .keine ∧
    neufestsetzung true false true true = .imAnhaengigenVerfahren ∧ neufestsetzung false false false true = .keine := by decide

/-- § 94b Abs 4 Satz 2: Anfangstermin eines Vorrückungs- oder Vergleichsstichtags: 1. Jänner (Jänner bis März), 1. Juli (April bis September),
    1. Jänner des Folgejahres (Oktober bis Dezember). @key p94b/abs4/satz2 @key p94b/abs4/z1 @key p94b/abs4/z2 @key p94b/abs4/z3 -/
def anfangstermin (d : Datum) : Datum :=
  if d.monat ≤ 3 then ⟨d.jahr, 1, 1⟩ else if d.monat ≤ 9 then ⟨d.jahr, 7, 1⟩ else ⟨d.jahr + 1, 1, 1⟩

/-- Befund: Ein Stichtag zwischen Oktober und Dezember zählt ab dem 1. Jänner des Folgejahres. -/
theorem vbg_lalt_anfangstermin_jahresende_ins_naechste : anfangstermin ⟨2000, 10, 1⟩ = ⟨2001, 1, 1⟩ ∧
    anfangstermin ⟨2000, 12, 31⟩ = ⟨2001, 1, 1⟩ ∧ anfangstermin ⟨2000, 9, 30⟩ = ⟨2000, 7, 1⟩ := by decide

example : anfangstermin ⟨2000, 1, 1⟩ = ⟨2000, 1, 1⟩ ∧ anfangstermin ⟨2000, 3, 31⟩ = ⟨2000, 1, 1⟩ ∧ anfangstermin ⟨2000, 4, 1⟩ = ⟨2000, 7, 1⟩ := by decide

/-- § 94b Abs 4 Satz 1: Neues Besoldungsdienstalter (Tage) zum 28. Februar 2015: um die Zeit zwischen den Anfangsterminen erhöht, wenn der
    Anfangstermin des Vergleichsstichtags vor dem des Vorrückungsstichtags liegt, sonst vermindert. `dauer`: Tage zwischen den beiden.
    @key p94b/abs4/satz1 @key p94b/abs4/s1 -/
def neuesBesoldungsdienstalter (alt : Nat) (vergleichVorVorrueckung : Bool) (dauer : Nat) : Nat :=
  if vergleichVorVorrueckung then alt + dauer else alt - dauer

/-- § 94b Abs 4a: Wurde die Stellung durch unmittelbare Anwendung des Unionsrechts neu festgesetzt, gilt als Ausgang das Besoldungsdienstalter
    nach dem letzten Vorrückungsstichtag ohne Zeiten vor dem 18. Lebensjahr. @key p94b/abs4a -/
def ausgangsBda (unionsrechtlichNeuFestgesetzt : Bool) (bdaAktuell bdaNachLetztemStichtag : Nat) : Nat :=
  if unionsrechtlichNeuFestgesetzt then bdaNachLetztemStichtag else bdaAktuell

/-- § 100 Abs 100 Z 1: Ausgangs-Besoldungsdienstalter (Tage) für die Neueinstufung derer, die nur deshalb nicht nach § 94b Abs 1 neu einzustufen waren, weil
    die entfallene Z 4 auf sie zutraf: das Besoldungsdienstalter, das sich bei einer Überleitung mit dem letzten Vorrückungsstichtag ergibt, der ohne die
    Zeiten vor dem 18. Lebensjahr festgesetzt wurde. Für andere sagt die Ziffer nichts (`none`). Die übrigen Voraussetzungen des § 94b Abs 1 bleiben zu prüfen
    (`neufestsetzung`).
    @key 10008115/p100/abs100/z1 -/
def neueinstufungAusgangsBda (nurWegenZ4Ausgenommen : Bool) (bdaAktuell bdaNachLetztemStichtagOhneVor18 : Nat) : Option Nat :=
  if nurWegenZ4Ausgenommen then some (ausgangsBda true bdaAktuell bdaNachLetztemStichtagOhneVor18) else none

example : neueinstufungAusgangsBda true 900 700 = some 700 ∧ neueinstufungAusgangsBda false 900 700 = none := by decide

/-- § 94b Abs 6 Schlussteil: Bei Vertragsbediensteten nach Abs 1 ohne anhängiges Verfahren erfolgt eine Nachzahlung abweichend von § 18a für
    Zeiten ab dem 1. Mai 2016. @key p94b/abs6/s1 -/
def nachzahlungAbMai2016 (anhaengigesVerfahren : Bool) (tag : Datum) : Wertung :=
  if anhaengigesVerfahren then .offen else .ofBool (Datum.le ⟨2016, 5, 1⟩ tag)

/-- § 94b Abs 7 Satz 1 und 3: Vor der Neufestsetzung nach Abs 1 oder 2 ist das vorläufige Ergebnis mitzuteilen; weitere Zeiten sind binnen sechs
    Monaten geltend zu machen und nachzuweisen, sonst werden sie nicht berücksichtigt. Mit Zustimmung kann die Frist verkürzt sein (`verkuerztBis`,
    das vereinbarte Ende). Ob sich das Ende am Wochenende oder Feiertag nach § 33 Abs 2 AVG verschiebt, sagt die Norm nicht: dann offen.
    `gleichwertigVorFestsetzung`: Es geht um Zeiten gleichwertiger Berufstätigkeit (§ 94c Abs 3 Z 3), geltend gemacht noch vor der Neufestsetzung;
    ihnen schadet der Ablauf der Frist nicht (Abs 8 letzter Satz; die Zustimmung nach § 94c bleibt nötig).
    @key p94b/abs7/satz1 @key p94b/abs7/satz3 @key p94b/abs8/s1/satz3 -/
def zeitenBeruecksichtigbar (mitteilung geltendGemacht : Datum) (verkuerztBis : Option Datum) (gleichwertigVorFestsetzung : Bool) : Wertung :=
  let ende := verkuerztBis.getD (Datum.plusMonate mitteilung 6)
  if gleichwertigVorFestsetzung || Datum.le geltendGemacht ende then .ja
  else if Datum.le geltendGemacht (Grundlagen.Fristende.fristendeAvg33 ende) then .offen else .nein

/-- § 94b Abs 10 Satz 1: Bleibt das neu festgesetzte Besoldungsdienstalter hinter dem mit dem Monat der Kundmachung des BGBl. I Nr. 137/2023
    erreichten zurück, gebührt ab dann eine Ergänzungszulage auf das Monatsentgelt des höheren (Monatsentgelte als Eingabe, Cent).
    @key p94b/abs10/satz1 -/
def ergaenzungszulage94b (bdaNeu bdaErreicht entgeltNeu entgeltHoeher : Nat) : Nat := if bdaNeu < bdaErreicht then entgeltHoeher - entgeltNeu else 0

example : neuesBesoldungsdienstalter 1000 true 182 = 1182 ∧ neuesBesoldungsdienstalter 1000 false 182 = 818 ∧ ausgangsBda true 900 700 = 700 ∧
    ausgangsBda false 900 700 = 900 ∧ nachzahlungAbMai2016 false ⟨2016, 4, 30⟩ = .nein ∧ nachzahlungAbMai2016 false ⟨2016, 5, 1⟩ = .ja ∧
    nachzahlungAbMai2016 true ⟨2017, 1, 1⟩ = .offen ∧ ergaenzungszulage94b 100 200 300000 320000 = 20000 ∧
    ergaenzungszulage94b 200 200 300000 320000 = 0 := by decide

/-- Mitteilung am 10. Jänner 2027: Ende 10. Juli 2027, ein Samstag; bis 12. Juli ist offen, ab 13. Juli zu spät. Verkürzt auf 31. März. -/
example : zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ none false = .ja ∧ zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 12⟩ none false = .offen ∧
    zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ none false = .nein ∧
    zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 31⟩) false = .nein ∧
    zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 3, 31⟩ (some ⟨2027, 3, 31⟩) false = .ja ∧
    zeitenBeruecksichtigbar ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ none true = .ja := by decide +kernel

/-! ## Vergleichsstichtag (§ 94c) -/

/-- § 94c Abs 3 Z 1: Zeiten vor dem 18. Lebensjahr sind nicht mehr ausgeschlossen. @key p94c/abs3/satz1 @key p94c/abs3/z1 -/
def ausschlussWegenAlter : Wertung := .nein

/-- § 94c Abs 3 Z 2: Studienzeiten an einer höheren Schule: nur zwischen dem Ablauf des 31. August des Jahres der Aufnahme in die zwölfte
    Schulstufe und dem Ablauf des 30. Juni des Folgejahres; je weitere Schulstufe über zwölf ein Jahr länger. Ergebnis: erster und letzter Tag
    des voranzustellenden Zeitraums. @key p94c/abs3/z2/satz1 @key p94c/abs3/z2/lita @key p94c/abs3/z2/litb @key p94c/abs3/z2/s1/satz1 @key p94c/abs3/z2/s1/satz2 -/
def studienfenster (jahrAufnahmeStufe12 weitereSchulstufen : Nat) : Datum × Datum :=
  (⟨jahrAufnahmeStufe12, 9, 1⟩, ⟨jahrAufnahmeStufe12 + 1 + weitereSchulstufen, 6, 30⟩)

/-- § 94c Abs 3 Z 3: Zeiten gleichwertiger Berufstätigkeit nach § 26 Abs 2 Z 1a sind mit Zustimmung der Bundeskanzlerin oder des
    Bundeskanzlers zur Gänze zu berücksichtigen, wenn sie vor dem 18. Lebensjahr zurückgelegt wurden oder danach und für sonstige Zeiten eine
    gesetzliche Höchstgrenze galt. @key p94c/abs3/z3/satz1 @key p94c/abs3/z3/lita @key p94c/abs3/z3/litb @key p94c/abs3/z3/s1 -/
def gleichwertigeZurGaenze (zustimmungKanzler vor18 hoechstgrenzeDamals : Bool) : Wertung :=
  if zustimmungKanzler && (vor18 || hoechstgrenzeDamals) then .ja else .offen

/-- § 94c Abs 3 Z 4 mit Abs 4: Sonstige Zeiten, die nicht zur Gänze voranzustellen sind: nur nach dem 30. Juni des Jahres, in dem neun
    Schuljahre erfüllt waren, und nur mit 42,86 %; galt damals die Höchstgrenze von drei Jahren zur Hälfte (`alteGrenzeDreiJahre`), höchstens
    drei Jahre und sechs Monate (`grenzeTage`) der Zeiten. Tage; ab- und aufgerundet.
    @key p94c/abs3/z4 @key p94c/abs4/satz1 -/
def sonstigeAnrechnung (tageNachSchulpflicht grenzeTage : Nat) (alteGrenzeDreiJahre : Bool) : Nat × Nat :=
  let t := if alteGrenzeDreiJahre then min tageNachSchulpflicht grenzeTage else tageNachSchulpflicht
  (t * 4286 / 10000, (t * 4286 + 9999) / 10000)

example : sonstigeAnrechnung 10000 0 false = (4286, 4286) ∧ sonstigeAnrechnung 5000 0 false = (2143, 2143) ∧
    sonstigeAnrechnung 100000 0 false = (42860, 42860) := by decide

/-- § 94c Abs 3 Z 5: Lehrzeiten in einem Ausbildungsverhältnis zu einer inländischen Gebietskörperschaft nur bei Eintritt nach dem 31. März 2000.
    @key p94c/abs3/z5 -/
def lehrzeitVoranzustellen (eintritt : Datum) : Bool := Datum.lt ⟨2000, 3, 31⟩ eintritt

/-- § 94c Abs 3 Z 6: Zeiten als wissenschaftlicher Mitarbeiter in Ausbildung nur bei Eintritt nach dem 30. September 2001.
    @key p94c/abs3/z6 -/
def mitarbeiterzeitVoranzustellen (eintritt : Datum) : Bool := Datum.lt ⟨2001, 9, 30⟩ eintritt

example : ausschlussWegenAlter = .nein ∧ studienfenster 1999 0 = (⟨1999, 9, 1⟩, ⟨2000, 6, 30⟩) ∧ studienfenster 1999 1 = (⟨1999, 9, 1⟩, ⟨2001, 6, 30⟩) ∧
    gleichwertigeZurGaenze true true false = .ja ∧ gleichwertigeZurGaenze true false true = .ja ∧
    gleichwertigeZurGaenze true false false = .offen ∧ gleichwertigeZurGaenze false true true = .offen ∧
    sonstigeAnrechnung 1000 1278 false = (428, 429) ∧ sonstigeAnrechnung 2000 1278 true = (547, 548) ∧
    sonstigeAnrechnung 2000 1278 false = (857, 858) ∧ sonstigeAnrechnung 1278 1278 true = (547, 548) ∧
    lehrzeitVoranzustellen ⟨2000, 3, 31⟩ = false ∧ lehrzeitVoranzustellen ⟨2000, 4, 1⟩ = true ∧
    mitarbeiterzeitVoranzustellen ⟨2001, 9, 30⟩ = false ∧ mitarbeiterzeitVoranzustellen ⟨2001, 10, 1⟩ = true := by decide

/-! ## Freizügigkeit (§ 94d) -/

/-- § 94d Abs 1 und 2: Anspruch auf Erhöhung des Besoldungsdienstalters um Zeiten gleichwertiger Berufstätigkeit (§ 26 Abs 2 Z 1a), die bisher
    nicht zur Gänze berücksichtigt wurden: für Personen mit erstmaliger Festsetzung des Vorrückungsstichtags ab dem 30. Juni nach neun
    Schuljahren (`z1`) oder mit Feststellung nach § 26 Abs 5 ab dem 12. Februar 2015 (`z2`), auf Antrag und mit Zustimmung der Bundeskanzlerin
    oder des Bundeskanzlers. Die Fristen des § 26 Abs 6 und 6a hindern den Antrag nicht. Ohne Zustimmung offen. @key p94d/abs1/satz1 @key p94d/abs1/z1 @key p94d/abs1/z2 @key p94d/abs1/s1/satz1 @key p94d/abs2/satz1 -/
def erhoehungAufAntrag (z1 z2 antrag zustimmungKanzler zeitenNichtZurGaenze : Bool) : Wertung :=
  if !(z1 || z2) || !zeitenNichtZurGaenze || !antrag then .offen else if zustimmungKanzler then .ja else .offen

/-- § 94d Abs 4 Satz 1: Keine Erhöhung, soweit die Zeiten von einem Verlust wie bei einer Überstellung oder von einem Vorbildungsausgleich
    betroffen gewesen wären (`betroffen`, Tage). Ergebnis: anrechenbare Tage. @key p94d/abs4/satz1 -/
def erhoehungsTage (gleichwertig betroffen : Nat) : Nat := gleichwertig - betroffen

/-- § 94d Abs 2 Satz 2: Wird der Antrag erst nach Ablauf der Fristen des § 26 Abs 6 oder 6a gestellt, ist eine Anrechnung zusätzlicher Zeiten
    über die in Abs 1 genannten hinaus ausgeschlossen. @key p94d/abs2/satz2 -/
def weitereZeitenAnrechenbar (antragNachFristablauf : Bool) : Wertung := if antragNachFristablauf then .nein else .offen

/-- § 94d Abs 5: Bei Nachzahlungen läuft die Verjährung des § 18a Abs 1 vom 8. Mai 2019 bis zum Ablauf des Tages der Kundmachung der
    2. Dienstrechts-Novelle 2019 nicht; `kundmachung`: dieser Tag (Eingabe). @key p94d/abs5 -/
def verjaehrungsHemmungAm (tag kundmachung : Datum) : Bool := Datum.le ⟨2019, 5, 8⟩ tag && Datum.le tag kundmachung

example : erhoehungAufAntrag true false true true true = .ja ∧ erhoehungAufAntrag false true true true true = .ja ∧
    erhoehungAufAntrag false false true true true = .offen ∧ erhoehungAufAntrag true false false true true = .offen ∧
    erhoehungAufAntrag true false true false true = .offen ∧ erhoehungAufAntrag true false true true false = .offen ∧
    erhoehungsTage 500 100 = 400 ∧ erhoehungsTage 50 100 = 0 ∧ weitereZeitenAnrechenbar true = .nein ∧
    weitereZeitenAnrechenbar false = .offen ∧ verjaehrungsHemmungAm ⟨2019, 5, 8⟩ ⟨2019, 7, 31⟩ = true ∧
    verjaehrungsHemmungAm ⟨2019, 5, 7⟩ ⟨2019, 7, 31⟩ = false ∧ verjaehrungsHemmungAm ⟨2019, 7, 31⟩ ⟨2019, 7, 31⟩ = true ∧
    verjaehrungsHemmungAm ⟨2019, 8, 1⟩ ⟨2019, 7, 31⟩ = false := by decide

/-! ## Landesschulräte (§ 94e) -/

/-- § 94e: Ist § 69 Abs 2 erster Satz nicht anzuwenden? Für Bedienstete eines früheren Landesschulrats oder des Stadtschulrats für Wien, die
    wegen der Bildungsdirektionen niedriger eingesetzt wurden, acht Jahre ab der Betrauung, längstens bis 31. Dezember 2026. Danach und ohne
    diese Voraussetzungen folgt aus § 94e nichts: `.nein` heißt, die Ausnahme besteht nicht mehr. @key p94e/t1 -/
def paragraph69Abs2Ausgeschlossen (bildungsdirektionEinrichtung : Bool) (betrauung tag : Datum) : Wertung :=
  if !bildungsdirektionEinrichtung then .offen
  else .ofBool (Datum.le betrauung tag && Datum.lt tag (Datum.plusJahre betrauung 8) && Datum.le tag ⟨2026, 12, 31⟩)

/-- Befund: Seit dem 1. Jänner 2027 besteht die Ausnahme nicht mehr, gleich wann betraut wurde. -/
theorem vbg_lalt_bildungsdirektion_ab_2027_ausgelaufen : paragraph69Abs2Ausgeschlossen true ⟨2019, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    paragraph69Abs2Ausgeschlossen true ⟨2019, 1, 1⟩ ⟨2026, 12, 31⟩ = .ja := by decide

example : paragraph69Abs2Ausgeschlossen true ⟨2019, 1, 1⟩ ⟨2027, 6, 1⟩ = .nein ∧ paragraph69Abs2Ausgeschlossen true ⟨2018, 1, 1⟩ ⟨2025, 12, 31⟩ = .ja ∧
    paragraph69Abs2Ausgeschlossen true ⟨2018, 1, 1⟩ ⟨2026, 1, 1⟩ = .nein ∧ paragraph69Abs2Ausgeschlossen false ⟨2019, 1, 1⟩ ⟨2020, 1, 1⟩ = .offen ∧
    paragraph69Abs2Ausgeschlossen true ⟨2019, 1, 1⟩ ⟨2018, 12, 31⟩ = .nein := by decide

example : paragraph69Abs2Ausgeschlossen true ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    paragraph69Abs2Ausgeschlossen true ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ = .ja := by decide

end AustrianLawLean.VBG.Vergleichsstichtag
