import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gem-VBG): Verwendungsbeschränkungen, Befristung von Führungsfunktionen, Melde- und Anzeigepflichten, Dienstweg, Geschenke

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 16 Gem-VBG (LSB40016134, in Kraft seit 1. Juni 2014).** Abs 3: Verheiratete, eingetragene Partner, Lebensgefährten,
Wahlkinder und Wahleltern sowie Verwandte und Verschwägerte „in auf- oder absteigender Linie oder bis einschließlich zum dritten
Grad der Seitenlinie“ dürfen nicht verwendet werden mit „Weisungs- oder Kontrollbefugnis der/des einen gegenüber der/dem anderen
Vertragsbediensteten“ oder bei „Verrechnung oder Geld- oder Materialgebarung.“ Abs 4: Der Bürgermeister „kann“ Ausnahmen
genehmigen, „wenn aus besonderen Gründen eine Beeinträchtigung dienstlicher Interessen nicht zu befürchten ist.“

**§ 16a Gem-VBG (LSB40026941, in Kraft seit 1. Jänner 2023).** Abs 1: Führungsfunktion befristet, „wobei maximal zwei
Befristungen zulässig sind und die Dauer der beiden Befristungen insgesamt fünf Jahre nicht übersteigen darf.“ Ohne gegenteilige
schriftliche Mitteilung des Dienstgebers bei Ablauf „gilt die Betrauung mit der Leitungsfunktion als unbefristet.“

**§ 19 Gem-VBG (LSB40031445, in Kraft seit 16. Juli 2026).** Abs 3: Leiterinnen und Leiter einer Dienststelle haben den begründeten
Verdacht „einer von Amts wegen zu verfolgenden gerichtlich strafbaren Handlung“, die den Wirkungsbereich der Dienststelle betrifft,
„unverzüglich“ zu melden oder anzuzeigen. Abs 4: Keine Pflicht „wenn die Meldung oder Anzeige eine amtliche Tätigkeit
beeinträchtigen würde, deren Wirksamkeit eines persönlichen Vertrauensverhältnisses bedarf“ oder „wenn und solange hinreichende
Gründe für die Annahme vorliegen, die Strafbarkeit der Tat werde binnen kurzem durch schadensbereinigende Maßnahmen entfallen.“
Abs 5: „erforderlichenfalls ist auch in den Fällen des Abs. 4 Meldung oder Anzeige zu erstatten.“ Die Abs 3 bis 5 lauteten in der
vorigen Fassung (LSB40026320) gleich.

**§ 22 Gem-VBG (LSB40026936, in Kraft seit 1. Jänner 2023).** Abs 1: Vertragsbedienstete melden den begründeten Verdacht
„unverzüglich der Leiterin oder dem Leiter der Dienststelle“; keine Pflicht bei Beeinträchtigung einer Tätigkeit mit persönlichem
Vertrauensverhältnis. Abs 2: Die Leitung „kann eine von Abs 1 abweichende Meldepflicht“ verfügen. Abs 3 zählt acht Meldeanlässe
auf („Soweit nicht in anderen Rechtsvorschriften weitere Meldepflichten festgelegt sind“).

**§ 23 Gem-VBG (LSB40026322, in Kraft seit 13. Oktober 2022).** Abs 1: Anbringen beim unmittelbaren Vorgesetzten. Abs 2: Vom
Dienstweg darf „bei Gefahr im Verzug sowie dann abgesehen werden, wenn die Einhaltung des Dienstweges den Vertragsbediensteten
billigerweise nicht zumutbar ist.“ Abs 3: Meldungen nach der Richtlinie (EU) 2019/1937 sind ausgenommen.

**§ 26 Gem-VBG (LSB40003594, in Kraft seit 1. Jänner 2002).** Abs 1: Verboten, „im Hinblick auf ihre amtliche Stellung“ Geschenke
oder Vorteile „zu fordern, anzunehmen oder sich versprechen zu lassen.“ Abs 2: „Orts- oder landesübliche Aufmerksamkeiten von
geringem Wert gelten nicht als Geschenke“. Abs 3: Ehrengeschenke dürfen entgegengenommen werden, die Gemeinde ist in Kenntnis zu
setzen; „Untersagt die Gemeindevorstehung innerhalb eines Monats die Annahme, ist das Ehrengeschenk zurückzugeben.“

Fassung: Gesetzesnummer 20000153, Landesrecht Salzburg: § 16 (`LSB40016134`), § 16a (`LSB40026941`), § 19 (`LSB40031445`), § 22 (`LSB40026936`), § 23 (`LSB40026322`),
§ 26 (`LSB40003594`).

**Geltungsbereich (§ 1, § 2):** Gemeinden und Gemeindeverbände im Land Salzburg ohne die Landeshauptstadt Salzburg, mit den
Ausnahmen des § 1 Abs 4 und allfälliger Verordnungen nach § 2. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor der oben genannten Fassung `none`, `leitungMussAnzeigen` vor dem 13. Oktober 2022 (LGBl.
Nr. 79/2022, § 130 Abs 18; die Abs 3 bis 5 des § 19 sind seither gleich). Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Unbefristet (§ 16a Abs 1 Satz 2):** `giltAlsUnbefristet` setzt voraus, dass die Befristung(en) abgelaufen sind (Annahme).
  Satz 2 nennt nur die ‚Leitungsfunktion‘; die Funktion liest die Führungsfunktion des Satzes 1 mit.
* **Seitenlinie (§ 16 Abs 3):** Verwandte und Verschwägerte in gerader Linie sind in jedem Grad erfasst, in der Seitenlinie bis zum
  dritten Grad; der Grad ist Eingabe.
* **Monatsfrist (§ 26 Abs 3):** Der Text sagt nicht, womit der Monat beginnt; das Modell beginnt mit dem Tag, an dem die Gemeinde in
  Kenntnis gesetzt wurde. Ob ein Ende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (§ 903 ABGB), bleibt `offen`.

## Befunde

* **Schutz geht vor (`schutz_geht_vor`):** Ist eine Meldung zum Schutz von Personen nötig, entfallen für die Leitung beide Ausnahmen
  des § 19 Abs 4.
* **Ohne Frist (§ 22 Abs 3):** Der Text nennt für die Meldungen keine Frist.

## Rechtsprechung

Abfragen (RIS, 28. 12. 2026, Rechtssätze VwGH und Justiz): ‚Gemeinde-Vertragsbedienstetengesetz‘ und ‚GdVBG Slbg 2001‘:
keine Treffer.

## Nicht modelliert

* § 26 Abs 1 für das Fordern und Sich-versprechen-Lassen, die Anzeigepflicht nach § 78 StPO (auf die § 19 Abs 3 verweist), §§ 17
  und 18 (allgemeine Pflichten, Weisungen), § 19 Abs 1 bis 2, 3a und 6, § 20 (Geheimhaltung), § 21 (Befangenheit), § 22a
  (Benachteiligungsverbot), § 25 (Gutachten), § 16 Abs 1 und 2, § 16a Abs 2.
@nicht-modelliert 20000153/p16/abs1: Verwendungen, die die österreichische Staatsbürgerschaft voraussetzen (Wertung).
@nicht-modelliert 20000153/p16/abs2: Nachsicht von Erfordernissen, Verweis auf andere Vorschriften.
@nicht-modelliert 20000153/p16a/abs2: Abberufung durch Beschluss, Verweise auf die Gemeindeordnung.
@nicht-modelliert 20000153/p19/abs1: Aufsichtspflichten ohne Maß.
@nicht-modelliert 20000153/p19/abs2: Organisationspflichten ohne Maß.
@nicht-modelliert 20000153/p19/abs3a: Meldestellen nach dem Hinweisgeberschutzgesetz.
@nicht-modelliert 20000153/p19/abs6: Hinwirken auf den Urlaubsverbrauch; die Folge steht in § 43.
@nicht-modelliert 20000153/p23/abs1: Anbringen beim unmittelbaren Vorgesetzten, Grundregel zu Abs 2 ohne eigene Folge.
@nicht-modelliert 20000153/p22/abs4: Daten und Beweismittel zu Abs 3 Z 7, ohne eigene Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 16a, 19, 22, 23, 26 Gem-VBG (Salzburg) | `schutz_geht_vor`

namespace AustrianLawLean.SbgGVBG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Verwendungsbeschränkungen (§ 16 Abs 3 und 4) -/

/-- § 16 Abs 3: Das Verhältnis zweier Vertragsbediensteter. Bei der Seitenlinie zählt der Grad. -/
inductive Verhaeltnis where
  | verheiratet
  | eingetragenePartnerschaft
  | lebensgemeinschaft
  | wahlkindschaft
  | geradeLinie
  | seitenlinie (grad : Nat)
  | anderes
  deriving DecidableEq, Repr

/-- § 16 Abs 3, erster Halbsatz: Ist das Verhältnis erfasst?

@key 20000153/p16/abs3 -/
def erfasst : Verhaeltnis → Bool
  | .verheiratet | .eingetragenePartnerschaft | .lebensgemeinschaft | .wahlkindschaft | .geradeLinie => true
  | .seitenlinie g => decide (g ≤ 3)
  | .anderes => false

/-- § 16 Abs 3 und 4: Ist die gemeinsame Verwendung verboten? `befugnis`: Weisung oder Kontrolle (Z 1); `gebarung`: Verrechnung,
Geld- oder Materialgebarung (Z 2); `ausnahmeGenehmigt`: der Bürgermeister hat nach Abs 4 genehmigt. `none` vor dem 1. Juni 2014.

@key 20000153/p16/abs3
@key 20000153/p16/abs4 -/
def verwendungVerboten (stichtag : Datum) (v : Verhaeltnis) (befugnis gebarung ausnahmeGenehmigt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2014, 6, 1⟩ then none
  else some (erfasst v && (befugnis || gebarung) && !ausnahmeGenehmigt)

example : verwendungVerboten ⟨2027, 1, 1⟩ (.seitenlinie 3) true false false = some true := by decide +kernel
example : verwendungVerboten ⟨2027, 1, 1⟩ (.seitenlinie 4) true false false = some false := by decide +kernel
example : verwendungVerboten ⟨2027, 1, 1⟩ .verheiratet false true false = some true := by decide +kernel
example : verwendungVerboten ⟨2027, 1, 1⟩ .lebensgemeinschaft false false false = some false := by decide +kernel
example : verwendungVerboten ⟨2027, 1, 1⟩ .geradeLinie true true true = some false := by decide +kernel
example : verwendungVerboten ⟨2014, 5, 31⟩ .verheiratet true true false = none := by decide +kernel

/-! ## Befristete Führungsfunktionen (§ 16a Abs 1) -/

/-- § 16a Abs 1: Sind die Befristungen (Dauer in Monaten, in ihrer Reihenfolge) zulässig? Höchstens zwei, zusammen höchstens fünf
Jahre. `gdoFunktion`: eine Funktion nach den §§ 43 Abs 1 Z 1 lit e oder 51 Abs 3 GdO 2019, nur dafür gilt die Bestimmung
(sonst `none`). `none` auch vor 2023.

@key 20000153/p16a/abs1 -/
def befristungenZulaessig (stichtag : Datum) (gdoFunktion : Bool) (monate : List Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ || !gdoFunktion then none else some (decide (monate.length ≤ 2) && decide (monate.sum ≤ 60))

/-- § 16a Abs 1 letzter Satz: Gilt die Betrauung nach Ablauf als unbefristet? Ohne schriftliche gegenteilige Mitteilung des
Dienstgebers ja. Annahme: Die Befristung ist abgelaufen. Lesart: Der Text nennt hier nur die Leitungsfunktion. `none` wie bei `befristungenZulaessig`.

@key 20000153/p16a/abs1 -/
def giltAlsUnbefristet (stichtag : Datum) (gdoFunktion schriftlicheGegenmitteilung : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ || !gdoFunktion then none else some (!schriftlicheGegenmitteilung)

/-- Ausgewiesen: entfaltet nur die Definition. Drei Befristungen sind nie zulässig, wie kurz sie auch sind. -/
theorem drei_befristungen_nie (stichtag : Datum) (a b c : Nat) (h : Datum.lt stichtag ⟨2023, 1, 1⟩ = false) :
    befristungenZulaessig stichtag true [a, b, c] = some false := by
  simp [befristungenZulaessig, h]

example : befristungenZulaessig ⟨2027, 1, 1⟩ true [6, 6, 6] = some false := drei_befristungen_nie _ _ _ _ (by decide)

example : befristungenZulaessig ⟨2027, 1, 1⟩ true [30, 30] = some true := by decide +kernel
example : befristungenZulaessig ⟨2027, 1, 1⟩ true [30, 31] = some false := by decide +kernel
example : befristungenZulaessig ⟨2027, 1, 1⟩ true [1, 1, 1] = some false := by decide +kernel
example : befristungenZulaessig ⟨2022, 12, 31⟩ true [12] = none := by decide +kernel
example : befristungenZulaessig ⟨2027, 1, 1⟩ false [12] = none := by decide +kernel
example : giltAlsUnbefristet ⟨2027, 1, 1⟩ true false = some true := by decide +kernel
example : giltAlsUnbefristet ⟨2027, 1, 1⟩ true true = some false := by decide +kernel
example : giltAlsUnbefristet ⟨2027, 1, 1⟩ false false = none := by decide +kernel

/-! ## Anzeige- und Meldepflichten (§§ 19, 22) -/

/-- Verdacht einer strafbaren Handlung, so wie ihn §§ 19 Abs 3 und 22 Abs 1 umschreiben. -/
structure Verdacht where
  begruendet : Wertung
  /-- Von Amts wegen zu verfolgende, gerichtlich strafbare Handlung. -/
  offizialdelikt : Bool
  imDienstBekannt : Bool
  /-- Betrifft den Wirkungsbereich der eigenen (bzw. geleiteten) Dienststelle. -/
  eigeneDienststelle : Bool

/-- Die gemeinsamen Voraussetzungen der §§ 19 Abs 3 und 22 Abs 1. -/
def tatbestand (v : Verdacht) : Wertung :=
  Wertung.und v.begruendet (Wertung.ofBool (v.offizialdelikt && v.imDienstBekannt && v.eigeneDienststelle))

/-- § 22 Abs 1 und 2: Muss eine Vertragsbedienstete ohne Leitungsfunktion an die Leitung melden? `vertrauen`: die Meldung würde
eine Tätigkeit mit persönlichem Vertrauensverhältnis beeinträchtigen (Ausnahme). Hat die Leitung nach Abs 2 etwas Abweichendes
verfügt (`abweichendVerfuegt`), gibt das Modell `offen`, weil der Inhalt der Verfügung nicht bekannt ist. `none` vor 2023.

@key 20000153/p22/abs1
@key 20000153/p22/abs2 -/
def mussMelden (stichtag : Datum) (v : Verdacht) (vertrauen : Wertung) (abweichendVerfuegt : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if abweichendVerfuegt then some .offen
  else some (Wertung.und (tatbestand v) (Wertung.nicht vertrauen))

/-- § 19 Abs 3 bis 5: Muss die Leitung melden oder anzeigen? Die Ausnahmen des Abs 4 (Vertrauensverhältnis, erwarteter Wegfall
der Strafbarkeit durch Schadensbereinigung) gelten nicht, soweit die Meldung nach Abs 5 zum Schutz nötig ist. `none` vor dem
13. Oktober 2022.

@key 20000153/p19/abs3
@key 20000153/p19/abs4
@key 20000153/p19/abs5 -/
def leitungMussAnzeigen (stichtag : Datum) (v : Verdacht) (vertrauen strafwegfallErwartet schutzNoetig : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 10, 13⟩ then none
  else some (Wertung.und (tatbestand v)
    (Wertung.oder schutzNoetig (Wertung.nicht (Wertung.oder vertrauen strafwegfallErwartet))))

/-- Muss zum Schutz gemeldet werden und liegt der Tatbestand vor, hindern weder Vertrauensverhältnis noch erwarteter Strafwegfall. -/
theorem schutz_geht_vor (stichtag : Datum) (v : Verdacht) (a b : Wertung) (h : Datum.lt stichtag ⟨2022, 10, 13⟩ = false)
    (ht : tatbestand v = .ja) : leitungMussAnzeigen stichtag v a b .ja = some .ja := by
  simp [leitungMussAnzeigen, h, ht, Wertung.und, Wertung.oder]

private def verdacht : Verdacht := ⟨.ja, true, true, true⟩

example : leitungMussAnzeigen ⟨2027, 1, 1⟩ verdacht .ja .ja .ja = some .ja :=
  schutz_geht_vor _ _ _ _ (by decide) (by decide)

example : leitungMussAnzeigen ⟨2027, 1, 1⟩ verdacht .ja .nein .ja = some .ja := by decide +kernel
example : leitungMussAnzeigen ⟨2027, 1, 1⟩ verdacht .ja .nein .nein = some .nein := by decide +kernel
example : leitungMussAnzeigen ⟨2027, 1, 1⟩ verdacht .nein .ja .nein = some .nein := by decide +kernel
example : leitungMussAnzeigen ⟨2027, 1, 1⟩ verdacht .nein .nein .nein = some .ja := by decide +kernel
example : leitungMussAnzeigen ⟨2027, 1, 1⟩ { verdacht with imDienstBekannt := false } .nein .nein .ja = some .nein := by
  decide +kernel
example : leitungMussAnzeigen ⟨2022, 10, 12⟩ verdacht .nein .nein .nein = none := by decide +kernel
example : mussMelden ⟨2027, 1, 1⟩ verdacht .nein false = some .ja := by decide +kernel
example : mussMelden ⟨2027, 1, 1⟩ verdacht .ja false = some .nein := by decide +kernel
example : mussMelden ⟨2027, 1, 1⟩ { verdacht with offizialdelikt := false } .nein false = some .nein := by decide +kernel
example : mussMelden ⟨2027, 1, 1⟩ { verdacht with eigeneDienststelle := false } .nein false = some .nein := by decide +kernel
example : mussMelden ⟨2027, 1, 1⟩ verdacht .nein true = some .offen := by decide +kernel
example : mussMelden ⟨2022, 12, 31⟩ verdacht .nein false = none := by decide +kernel

/-- § 22 Abs 3 Z 1 bis 8: die Meldeanlässe; `anderes` steht für alles, was dort nicht genannt ist. -/
inductive Anlass where
  | name | familienstand | staatsbuergerschaft | wohnsitz
  | verlustBerechtigung | behindertenbescheid | dienstverhinderungDurchDritte | pension
  | anderes
  deriving DecidableEq, Repr

/-- § 22 Abs 3: Ist der Anlass nach dieser Bestimmung zu melden? `none` für nicht genannte Anlässe (andere Vorschriften können
weitere Meldepflichten festlegen) und vor 2023. Eine Frist nennt der Text nicht.

@key 20000153/p22/abs3 -/
def anlassZuMelden (stichtag : Datum) : Anlass → Option Bool
  | .anderes => none
  | _ => if Datum.lt stichtag ⟨2023, 1, 1⟩ then none else some true

example : anlassZuMelden ⟨2027, 1, 1⟩ .wohnsitz = some true := by decide +kernel
example : anlassZuMelden ⟨2027, 1, 1⟩ .anderes = none := by decide +kernel
example : anlassZuMelden ⟨2022, 12, 31⟩ .wohnsitz = none := by decide +kernel

/-! ## Dienstweg (§ 23) -/

/-- § 23 Abs 2 und 3: Darf der Dienstweg übergangen werden? Bei Gefahr im Verzug, bei Unzumutbarkeit oder für eine Meldung nach
der Richtlinie (EU) 2019/1937, wenn ein hinreichender Grund zur Annahme bestand, dass sie wahr ist und in deren Anwendungsbereich
fällt (`hinweisgeberSchutz`). `none` vor dem 13. Oktober 2022.

@key 20000153/p23/abs2
@key 20000153/p23/abs3 -/
def dienstwegEntbehrlich (stichtag : Datum) (gefahrImVerzug unzumutbar hinweisgeberSchutz : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 10, 13⟩ then none
  else some (Wertung.oder gefahrImVerzug (Wertung.oder unzumutbar hinweisgeberSchutz))

example : dienstwegEntbehrlich ⟨2027, 1, 1⟩ .ja .nein .nein = some .ja := by decide +kernel
example : dienstwegEntbehrlich ⟨2027, 1, 1⟩ .nein .nein .nein = some .nein := by decide +kernel
example : dienstwegEntbehrlich ⟨2027, 1, 1⟩ .nein .offen .nein = some .offen := by decide +kernel
example : dienstwegEntbehrlich ⟨2022, 10, 12⟩ .ja .ja .ja = none := by decide +kernel

/-! ## Geschenke (§ 26) -/

/-- Ergebnis der Annahme eines Vorteils. -/
inductive Geschenk where
  /-- Nach Abs 1 verboten. -/
  | verboten
  /-- Abs 2: kein Geschenk. -/
  | aufmerksamkeit
  /-- Abs 3: Ehrengeschenk; annehmen erlaubt, Gemeinde in Kenntnis setzen. -/
  | ehrengeschenk
  /-- Abs 1 greift nicht: nicht im Hinblick auf die amtliche Stellung. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 26: Einordnung eines angenommenen Geschenks (nicht eines geforderten oder versprochenen Vorteils). `amtlich`: im Hinblick auf die amtliche Stellung; `ueblichGering`: orts- oder landesübliche
Aufmerksamkeit von geringem Wert (Abs 2); `ehren`: Ehrengeschenk (Abs 3). `none`, wenn eine Wertung offen ist, die das Ergebnis
bestimmt.

@key 20000153/p26/abs1
@key 20000153/p26/abs2
@key 20000153/p26/abs3 -/
def einordnen (amtlich : Bool) (ueblichGering ehren : Wertung) : Option Geschenk :=
  if !amtlich then some .nichtErfasst
  else match ueblichGering, ehren with
    | .ja, _ => some .aufmerksamkeit
    | .nein, .ja => some .ehrengeschenk
    | .nein, .nein => some .verboten
    | _, _ => none

example : einordnen true .nein .nein = some .verboten := by decide
example : einordnen true .ja .nein = some .aufmerksamkeit := by decide
example : einordnen true .nein .ja = some .ehrengeschenk := by decide
example : einordnen true .offen .nein = none := by decide
example : einordnen false .nein .nein = some .nichtErfasst := by decide

/-- § 26 Abs 3 letzter Satz: Muss das Ehrengeschenk zurückgegeben werden, wenn die Gemeindevorstehung am `untersagt` die Annahme
untersagt, nachdem sie am `kenntnis` in Kenntnis gesetzt wurde? `ja` bis zum Tag mit derselben Zahl im Folgemonat, `nein` nach dem
auf den nächsten Werktag verschobenen Ende, dazwischen `offen`; `none` vor 2002.

@key 20000153/p26/abs3 -/
def rueckgabe (kenntnis untersagt : Datum) : Option Wertung :=
  if Datum.lt kenntnis ⟨2002, 1, 1⟩ then none
  else
    let ende := Datum.plusMonate kenntnis 1
    let spaet := (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) ende.toTag).spaet
    some ((Fristende.Ende.aus ende.toTag spaet).rechtzeitig untersagt.toTag)

example : rueckgabe ⟨2027, 3, 8⟩ ⟨2027, 4, 8⟩ = some .ja := by decide +kernel
example : rueckgabe ⟨2027, 3, 8⟩ ⟨2027, 4, 9⟩ = some .nein := by decide +kernel
example : rueckgabe ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = some .offen := by decide +kernel
example : rueckgabe ⟨2001, 12, 31⟩ ⟨2002, 1, 5⟩ = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Pflichten
