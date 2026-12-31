import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Reisegebührenvorschrift: Dienstreise, Tages- und Nächtigungsgebühr, Zuteilung, Trennung, Pauschale, Fristen

**Landesrecht (Tirol).** Reisegebührenvorschrift, Tiroler (TRGV), LGBl. Nr. 45/1996 (in Kraft seit 1. August 1996, § 18),
Gesetzesnummer 10000218. Fassung: RIS, Landesrecht Tirol, Abruf am 30. Dezember 2026 für den Stichtag 31. Dezember 2026.
Dokumentnummern: § 3 `LTI40033092`, § 8 `LTI40049444`, § 12 `LTI40033101`, § 13 `LTI40033102`, § 14 `LTI40033103`,
§ 16 `LTI40033105`. Die Höhe von Tages- und Nächtigungsgebühr und das Kilometergeld setzt die Landesregierung durch Verordnung
fest (§§ 7 Abs 5, 8 Abs 1 und 2); die Rechnungen nach § 8 nehmen den Satz weiter als Eingabe in Cent.


Fassung: RIS, Landesrecht Tirol, Reisegebührenverordnung (LGBl. Nr. 3/2012, Gesetzesnummer 20000503, zuletzt geändert durch VBl.
Tirol Nr. 113/2025), abgefragt am 31. Dezember 2026, am 31. Dezember 2026 und am 1. Jänner 2027 gleich: § 1 (`LTI40053175`),
§ 2 (`LTI40050716`). Seit 17. September 2025 (§ 1) und 1. Juli 2024 (§ 2); frühere Fassungen rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.

Zitate (wörtlich):
* **§ 3 Abs 1 Satz 1:** „mehr als zwei Kilometer beträgt“
* **§ 8 Abs 1 Satz 4:** „Bruchteile bis zu vier Stunden bleiben unberücksichtigt.“
* **§ 8 Abs 1 Satz 6:** „Bruchteile von mehr als zehn Stunden werden als volle 24 Stunden gerechnet.“
* **§ 8 Abs 3:** „wenn eine Dienstreise in Orte führt, von denen aus der Dienstort oder der Wohnort unter Benützung eines
  Massenbeförderungsmittels innerhalb einer Fahrzeit von höchstens eineinhalb Stunden erreicht werden kann.“
* **§ 8 Abs 5 Satz 1:** „bis zur dreifachen Höhe der Nächtigungsgebühr ersetzt werden“
* **§ 12 Abs 3 Satz 2:** „Ab dem 16. Tag der Dienstverhinderung wird die Pauschalvergütung für jeden Tag der Dienstverhinderung um ein Dreißigstel gekürzt.“
* **§ 13 Abs 2 Satz 1:** „Die Zuteilungsgebühr beträgt für die ersten 30 Tage 100 v. H. der Tagesgebühr und der Nächtigungsgebühr.“
* **§ 16 Abs 1 Satz 1:** „bis zum Ende des dritten Kalendermonats geltend zu machen, der der Beendigung der Dienstreise oder der Übersiedlung folgt.“
* **§ 16 Abs 2 Satz 1:** „bis zum Ende des drittfolgenden Kalendermonats geltend zu machen.“
* **§ 16 Abs 1 Satz 3:** „Wird die Reiserechnung nicht fristgerecht vorgelegt, so erlischt der Anspruch auf Gebühren.“
* **§ 2 Abs 1 Reisegebührenverordnung:** „Die Tagesgebühr beträgt 36,50 Euro.“
* **§ 2 Abs 2 Reisegebührenverordnung:** „bei Reisen innerhalb Tirols 37,70 Euro und bei Reisen in andere Länder 50,30 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die gelesene Fassung gilt für Dienstreisen ab dem 1. Jänner 2012 (§§ 3, 12, 13, 14, 16); § 8 hat seit 19. August 2023 die
Fassung `LTI40049444`. Die Fassung 1. Jänner 2012 bis 18. August 2023 (im Abruf vom 30. Dezember 2026 gegengeprüft) hat für § 8 Abs 1 bis 5 denselben
Wortlaut; geändert hat sich nur der Verweis auf die Bundesregelung in Abs 6 (nicht modelliert). Vor 2012 galten andere
Fassungen (1. August 1996 bis 31. Dezember 2011), die hier nicht gelesen sind. Die Funktionen ohne Datum sagen für frühere
Reisen ohne Warnung dasselbe wie für 2012 und später; sie sind deshalb nur für Ereignisse ab 1. Jänner 2012 zu verwenden. Die
Fristfunktionen (`fristergebnis`, `zuteilungsFrist`) geben vor 2012 `nichtGeregelt`.

## Rechtsprechung

Am 30. Dezember 2026 im RIS nach dem Titel ‚Tiroler Reisegebührenvorschrift‘ gesucht (Vwgh, Lvwg, Vfgh): kein Rechtssatz zu diesem
Gesetz gefunden. Die Abfrage ist nicht je Paragraph wiederholt; eine Entscheidung, die eine der Bestimmungen unten auslegt,
wäre eine Auslegung im Sinn des Modells und ist nicht geprüft.

## Lesarten und Annahmen

* **Lesart, § 8 Abs 1:** Der Bruchteil ist der Rest der Dienstreisedauer nach vollen 24 Stunden. Das Gesetz sagt das nicht
  ausdrücklich; es spricht von „Bruchteilen“.
* **Lesart, § 13 Abs 2 und § 14 Abs 6:** Der „31. Tag“ zählt ab dem ersten Tag der Zuteilung (bzw. Trennung), Tag 1 ist der
  Ankunftstag.
* **Lesart, § 12 Abs 3:** Die 15 Tage zählen über das ganze Kalenderjahr (Verhinderungstage vor dem Monat und im Monat, ohne
  Erholungsurlaub); gekürzt wird die Pauschale des Monats, in dem der Tag liegt. Die Eingabe sind diese beiden Zahlen.
* **Lesart, § 16 Abs 2:** Der Anspruch auf eine Monatsgebühr wird nach dem Ende des Monats geltend gemacht; Einreichen
  im selben Monat ist im Text nicht geregelt und gibt `nichtGeregelt`.
* **Lesart, § 16 Abs 1:** „bis zum Ende des dritten Kalendermonats“ heißt: Eine Einreichung an jedem Tag des dritten Monats
  nach der Beendigung ist rechtzeitig. Die Frist wird in ganzen Monaten gerechnet. Endet der Monat an einem Samstag, Sonntag
  oder Feiertag, ist eine Einreichung im Folgemonat offen: Das Gesetz sagt nichts zur Verschiebung (§ 33 AVG, § 903 ABGB
  sind nicht geprüft). Die Eingabe `fristEndeWerktag` sagt, ob der letzte Tag des Monats ein Werktag ist.
* **Frühjahr 2020:** Ob die Hemmung nach dem COVID-19-VwBG auf Ansprüche gegen den Dienstgeber passt, ist nicht geprüft.
  Berührt eine Frist den März oder April 2020, sagt das Modell `nichtGeregelt`, nie „verspätet“.

## Befunde

* **Eine längere Dienstreise bekommt nie weniger Tagesgebühr (`tagesgebuehrDrittel_monoton`):** Die Stufen von § 8 Abs 1
  greifen so ineinander, dass die Zahl der Drittel nie fällt. Die Stufengrenzen bei 4, 7 und 10 Stunden stehen in
  `tagesgebuehr_4h`, `tagesgebuehr_7h` und `tagesgebuehr_10h`, je beidseitig.
* **Mehr als zehn Stunden Rest ergeben eine volle Tagesgebühr, nicht zwei Drittel (`tagesgebuehr_10h`):** Mit 10 Stunden
  und einer Minute gilt der ganze Tag, mit genau 10 Stunden zwei Drittel.
* **Ein Drittel oder zwei Drittel eines Tagessatzes ergibt oft keinen ganzen Cent (`drittelBetrag`):** Das Gesetz rundet nicht.
  Dann ist der Betrag `none`, nie gerundet.
* **Der Frühstücksabzug ist nur dann 15 v. H. der Tagesgebühr, wenn noch eine Tagesgebühr besteht (`fruehstuecksAbzug`).** Ohne
  Anspruch auf die Tagesgebühr gibt es keinen Abzug.
* **Die Obergrenze des Nächtigungsersatzes ist die dreifache Nächtigungsgebühr; die Ermessensgrenze ist nicht der Anspruch
  (`naechtigungsErsatzGrenze`):** Nach § 8 Abs 5 Satz 1 „können“ die Kosten bis zur Obergrenze ersetzt werden, die Befugnis
  ist Ermessen. Mit dienstlichem Auftrag zu einer bestimmten Unterkunft gibt es keine Obergrenze.
* **Werden in einem Monat mehr als 30 Tage gekürzt, gibt die Pauschale keine Auskunft (`pauschaleDreissigstel`):** Die Kürzung trifft
  die Pauschale des Monats; ein Monat mit 31 gekürzten Tagen ergibt mehr als 30 Dreißigstel, dann sagt der Text nichts.
  Das Modell sagt `none`.
* **Eine Zuteilung ab dem 31. Tag hat die Hälfte (`zuteilungsProzent`); die Trennungsgebühr hängt zusätzlich an den
  Voraussetzungen des § 14 Abs 6 (`trennungsProzent`).**
* **Die Höhe steht in der Verordnung (`tirol_verordnung_saetze`):** Seit 1. Juli 2024 beträgt die Tagesgebühr 36,50 Euro, die
  Nächtigungsgebühr in Tirol 37,70 Euro und in andere Länder 50,30 Euro. Bei Dienstreisen ins Ausland gelten nach § 8 Abs 6
  die Bundessätze, mindestens diese Beträge (nicht gerechnet).
* **Die Frist von § 16 Abs 1 und Abs 2 ist ein Monatsende (`fristEndeMonat_jahreswechsel`):** Eine Reise, die im November 2027
  endet, hat die Frist bis Ende Februar 2028, nicht bis Ende November 2027.

## Nicht modelliert

§ 2 Abs 1 bis 3 (Anspruch, Kürzung wegen ungerechtfertigten Mehraufwandes: Wertung, nicht eingegeben), § 3 Abs 1 Satz 2
lit a bis c (Gleichstellungen: sie setzen nach dem Wortlaut die Wegstrecke von mehr als zwei Kilometern voraus, hier nicht
eigens formalisiert), § 3 Abs 2 bis 5 (Dienstverrichtung, Dienstzuteilung, Versetzung und Dienstort: Begriffe, die als Eingabe
kommen), § 4 bis § 7 (Reisekostenvergütung, Fahrkarten, Jahresticket, Flugkosten: Kostennachweis; die Höhe des
Kilometergeldes steht in `kilometergeldCent`, die Genehmigung nicht), § 8 Abs 2 Satz 1 (je Nacht eine Nächtigungsgebühr: die Zahl der Nächte ist Sache der Rechnung), § 8 Abs 5 Satz 1 (der
Nachweis der Kosten: Eingabe, nicht geprüft), § 8 Abs 6 (Auslandssätze nach dem Bundesrecht und das „mindestens“ der
Tirol-Sätze), § 9 (Dauer: als Eingabe in Minuten), § 10, § 11 Abs 1 und 3 (Wegkosten, Sicherheitswache), § 12 Abs 1 und 2
(Pauschalvergütung: Deckel nach Abs 1 und Änderung nach Abs 2: Wertung bzw. Verordnung), § 13 Abs 1, 4, 5 und 6 (Anspruch
auf die Zuteilungsgebühr, Wohnort, Urlaub, Dienstreise vom Zuteilungsort), § 13 Abs 3 lit a (Fahrtkostenersatz, höchstens
die Nächtigungsgebühr), § 14 Abs 1 bis 5 (Übersiedlung: Umzugsvergütung als 50 v. H. des Monatsbezugs ist Gehaltsrecht,
Frachtkosten sind Nachweis), § 14 Abs 6 Satz 1 (die Voraussetzungen „verheiratet“, Anspruch auf Übersiedlungsgebühren,
doppelter Haushalt und „zumutbare Wohnung“ sind Eingaben in `trennungsProzent`, nicht geprüft), § 15 (Lehrveranstaltungen:
Ermessen), § 16 Abs 3 und 4 (Vorschuss, Verantwortung des Rechnungslegers) sowie die Zeitgrenze des § 14 Abs 6 Satz 1
„längstens jedoch für sechs Monate“ (als Eingabe, Zählweise nicht im Gesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 Reisegebührenverordnung; §§ 3, 8, 12, 13, 14 (Abs 6), 16 TRGV: Dienstreise, Tagesgebühr, Nächtigung, Pauschale, Zuteilung, Fristen | `tirol_verordnung_saetze`, `tagesgebuehrDrittel_monoton`, `fristEndeMonat_jahreswechsel`, `pauschaleDreissigstel_monat`

namespace AustrianLawLean.TirolRGV.Reisegebuehr

open AustrianLawLean.Grundlagen

/-! ## Höhe der Gebühren (Reisegebührenverordnung) -/

/-- **§ 2 Abs 1 Reisegebührenverordnung:** Tagesgebühr in Cent am `tag`. Vor dem 1. Juli 2024 (frühere Fassungen nicht
gerechnet) `none`. @key 20000503/p2/abs1/satz1 -/
def tagesgebuehrCent (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2024, 7, 1⟩ then none else some 3650

/-- **§ 2 Abs 2 Reisegebührenverordnung:** Nächtigungsgebühr in Cent am `tag`; `inTirol`: Reise innerhalb Tirols, sonst in ein
anderes Land. Bei Reisen ins Ausland gilt nach § 8 Abs 6 TRGV der höhere Bundessatz (nicht gerechnet). Vor dem 1. Juli 2024
`none`. @key 20000503/p2/abs2/satz1 -/
def naechtigungsgebuehrCent (tag : Datum) (inTirol : Bool) : Option Nat :=
  if Datum.lt tag ⟨2024, 7, 1⟩ then none else some (if inTirol then 3770 else 5030)

/-- Die Fahrzeugarten des § 1 Reisegebührenverordnung. -/
inductive Fahrzeug where
  /-- Motorfahrrad oder Motorrad (lit a). -/
  | zweirad
  /-- Personen- oder Kombinationskraftwagen (lit b). -/
  | pkw
  /-- Jede dienstlich notwendig mitbeförderte Person (lit c). -/
  | mitbefoerdert
  deriving DecidableEq, Repr

/-- **§ 1 Reisegebührenverordnung:** Kilometergeld in Cent je Fahrkilometer. Nur für genehmigte Fahrten mit dem eigenen
Kraftfahrzeug (§ 7 Abs 5 TRGV; Genehmigung nicht geprüft). Vor dem 17. September 2025 `none`.
@key 20000503/p1/t1/satz1
@key 20000503/p1/lita
@key 20000503/p1/litb
@key 20000503/p1/litc -/
def kilometergeldCent (tag : Datum) (f : Fahrzeug) : Option Nat :=
  if Datum.lt tag ⟨2025, 9, 17⟩ then none else
  some (match f with
    | .zweirad => 25
    | .pkw => 50
    | .mitbefoerdert => 15)

/-- **Satz (Höhe seit 2024):** Am 1. Jänner 2027 beträgt die Tagesgebühr 36,50 Euro und die Nächtigungsgebühr 37,70 Euro in
Tirol, 50,30 Euro in andere Länder. -/
theorem tirol_verordnung_saetze :
    tagesgebuehrCent ⟨2027, 1, 1⟩ = some 3650 ∧ naechtigungsgebuehrCent ⟨2027, 1, 1⟩ true = some 3770 ∧
    naechtigungsgebuehrCent ⟨2027, 1, 1⟩ false = some 5030 := by decide

/-- Kilometergeld: 25, 50 und 15 Cent. -/
example : kilometergeldCent ⟨2027, 1, 1⟩ .zweirad = some 25 ∧ kilometergeldCent ⟨2027, 1, 1⟩ .pkw = some 50 ∧
    kilometergeldCent ⟨2027, 1, 1⟩ .mitbefoerdert = some 15 := by decide

/-- Die Grenztage: Vor der gerechneten Fassung keine Zahl. -/
example : tagesgebuehrCent ⟨2024, 7, 1⟩ = some 3650 ∧ tagesgebuehrCent ⟨2024, 6, 30⟩ = none ∧
    naechtigungsgebuehrCent ⟨2024, 7, 1⟩ true = some 3770 ∧ naechtigungsgebuehrCent ⟨2024, 6, 30⟩ true = none ∧
    kilometergeldCent ⟨2025, 9, 17⟩ .pkw = some 50 ∧ kilometergeldCent ⟨2025, 9, 16⟩ .pkw = none := by decide

/-! ## § 3 Abs 1: Dienstreise -/

/-- **§ 3 Abs 1 Satz 1:** Dienstreise, wenn der Bedienstete einen Dienstauftrag an einem Ort außerhalb des Dienstortes ausführt
und die Wegstrecke von der Dienststelle zu diesem Ort mehr als zwei Kilometer beträgt. `wegMeter` ist die Wegstrecke in Metern
(Eingabe). Die Gleichstellungen des Satzes 2 sind nicht erfasst. -/
def istDienstreise (dienstauftrag ausserhalbDienstort : Bool) (wegMeter : Nat) : Bool :=
  dienstauftrag && ausserhalbDienstort && decide (2000 < wegMeter)

example : istDienstreise true true 2500 = true := by decide

theorem istDienstreise_grenze :
    istDienstreise true true 2000 = false ∧ istDienstreise true true 2001 = true := by
  decide

/-! ## § 8 Abs 1: Tagesgebühr nach Bruchteilen -/

/-- **§ 8 Abs 1 Sätze 3 bis 6:** Anzahl der Drittel einer Tagesgebühr für eine Dienstreise von `minuten` Minuten. Die Dauer
(§ 9 Abs 1: von der fahrplanmäßigen Abfahrt bis zur tatsächlichen Ankunft) ist Eingabe. Lesart: Der Bruchteil ist der Rest nach
vollen 24 Stunden. Rest bis 240 Minuten: nichts; mehr als 240 bis 420: ein Drittel; mehr als 420 bis 600: zwei Drittel;
mehr als 600: volle Tagesgebühr (drei Drittel). -/
def tagesgebuehrDrittel (minuten : Nat) : Nat :=
  if minuten % 1440 ≤ 240 then 3 * (minuten / 1440)
  else if minuten % 1440 ≤ 420 then 3 * (minuten / 1440) + 1
  else if minuten % 1440 ≤ 600 then 3 * (minuten / 1440) + 2
  else 3 * (minuten / 1440 + 1)

theorem tagesgebuehr_4h : tagesgebuehrDrittel 240 = 0 ∧ tagesgebuehrDrittel 241 = 1 := by
  decide

theorem tagesgebuehr_7h : tagesgebuehrDrittel 420 = 1 ∧ tagesgebuehrDrittel 421 = 2 := by
  decide

theorem tagesgebuehr_10h : tagesgebuehrDrittel 600 = 2 ∧ tagesgebuehrDrittel 601 = 3 := by
  decide

/-- Eine Dienstreise von einem Tag und zehn Stunden hat fünf Drittel, nicht sechs. -/
example : tagesgebuehrDrittel (1440 + 600) = 5 := by decide

/-- Eine Dienstreise von einem Tag und zehn Stunden und einer Minute hat sechs Drittel: zwei volle Tage. -/
example : tagesgebuehrDrittel (1440 + 601) = 6 := by decide

/-- Mehr Dienstreisezeit gibt nie weniger Drittel der Tagesgebühr. -/
theorem tagesgebuehrDrittel_monoton {a b : Nat} (h : a ≤ b) :
    tagesgebuehrDrittel a ≤ tagesgebuehrDrittel b := by
  unfold tagesgebuehrDrittel
  repeat' split
  all_goals omega

/-- **§ 8 Abs 4 Satz 1:** Wird die Verpflegung kostenlos zur Verfügung gestellt, besteht kein Anspruch auf Tagesgebühr. Dazu § 11
Abs 2: Bei Dienstverrichtungen im Dienstort gibt es keine Tagesgebühr. Die freie Unterkunft nimmt der Tagesgebühr nichts; sie
wirkt nur auf die Nächtigungsgebühr (`nachtigungsgebuehrEntfaellt`). -/
def tagesgebuehrGesamt (dienstreise verpflegungKostenlos : Bool) (minuten : Nat) : Nat :=
  if dienstreise && !verpflegungKostenlos then tagesgebuehrDrittel minuten else 0

example : tagesgebuehrGesamt true false 2040 = 5 := by decide

example : tagesgebuehrGesamt false false 2040 = 0 := by decide

/-! ## Beträge in ganzen Cent -/

/-- Betrag in Cent für `drittel` Drittel eines Tagessatzes von `satzCent` Cent. Das Gesetz rundet nicht: ergibt sich kein ganzer
Cent, ist der Betrag `none` (nicht geregelt), nie gerundet. -/
def drittelBetrag (satzCent drittel : Nat) : Option Nat :=
  if (satzCent * drittel) % 3 = 0 then some (satzCent * drittel / 3) else none

/-- Betrag in Cent für `prozent` v. H. eines Satzes. Gleiche Regel wie bei `drittelBetrag`: kein Runden. -/
def prozentBetrag (satzCent prozent : Nat) : Option Nat :=
  if (satzCent * prozent) % 100 = 0 then some (satzCent * prozent / 100) else none

example : drittelBetrag 3000 1 = some 1000 := by decide

/-- Ein Tagessatz von 1 000 Cent (10 Euro) gibt ein Drittel von 333,33 Cent: nicht ganzzahlig, also `none`. -/
example : drittelBetrag 1000 1 = none := by decide

/-! ## § 8 Abs 3 und 4: Nächtigungsgebühr entfällt -/

/-- **§ 8 Abs 3 und Abs 4 Satz 1:** Die Nächtigungsgebühr entfällt, wenn die Kosten einer Schlafstelle im Massenbeförderungsmittel
ersetzt werden, wenn die Unterkunft kostenlos zur Verfügung gestellt wird (Abs 4), oder wenn der Reiseort von Dienstort oder
Wohnort aus mit einem Massenbeförderungsmittel in höchstens eineinhalb Stunden erreichbar ist. `fahrzeitMinuten` ist die
kürzeste Fahrzeit vom Reiseort zum Dienstort oder Wohnort (Eingabe). `true`: die Gebühr entfällt. -/
def nachtigungsgebuehrEntfaellt (schlafstelleErsetzt unterkunftKostenlos : Bool) (fahrzeitMinuten : Nat) : Bool :=
  schlafstelleErsetzt || unterkunftKostenlos || decide (fahrzeitMinuten ≤ 90)

theorem nachtigungsgebuehr_grenze :
    nachtigungsgebuehrEntfaellt false false 90 = true ∧ nachtigungsgebuehrEntfaellt false false 91 = false := by
  decide

example : nachtigungsgebuehrEntfaellt false true 300 = true := by decide

/-! ## § 8 Abs 4 Satz 2: Frühstück -/

/-- **§ 8 Abs 4 Satz 2:** Ist das Frühstück in den Nächtigungskosten enthalten, sind 15 v. H. der Tagesgebühr abzuziehen, wenn noch
Anspruch auf eine Tagesgebühr besteht. Sonst gibt es keinen Abzug. -/
def fruehstuecksAbzug (fruehstueckEnthalten tagesgebuehrAnspruch : Bool) (satzCent : Nat) : Option Nat :=
  if fruehstueckEnthalten && tagesgebuehrAnspruch then prozentBetrag satzCent 15 else some 0

example : fruehstuecksAbzug true true 2000 = some 300 := by decide

/-- Bei 1 001 Cent Tagessatz ergibt 15 v. H. nicht ganze Cent: `none`, nicht gerundet. -/
example : fruehstuecksAbzug true true 1001 = none := by decide

/-! ## § 8 Abs 5: Nächtigungskosten über der Gebühr -/

/-- Grenze des Ersatzes der Nächtigungskosten. -/
inductive Grenze where
  | hoechstens (betrag : Nat)
  | unbegrenzt
  deriving DecidableEq, Repr

/-- **§ 8 Abs 5:** Übersteigen die Nächtigungskosten die Gebühr, können sie gegen Vorlage eines entsprechenden Nachweises bis zur
dreifachen Höhe ersetzt werden (Ermessen; die Obergrenze ist hier, die Befugnis und der Nachweis nicht). Mit dienstlichem Auftrag,
eine bestimmte Unterkunft zu benützen, gibt es keine Obergrenze. -/
def naechtigungsErsatzGrenze (naechtigungsgebuehrCent : Nat) (dienstlicherAuftrag : Bool) : Grenze :=
  if dienstlicherAuftrag then .unbegrenzt else .hoechstens (3 * naechtigungsgebuehrCent)

example : naechtigungsErsatzGrenze 4000 false = .hoechstens 12000 := by decide

example : naechtigungsErsatzGrenze 4000 true = .unbegrenzt := by decide

/-! ## § 12 Abs 3: Pauschale bei Dienstverhinderung -/

/-- **§ 12 Abs 3:** Verhinderungstage ohne Erholungsurlaub, die im Kalenderjahr vor dem Monat liegen (`tageVorMonat`) und im Monat
selbst (`tageImMonat`). Bis zum 15. Tag des Jahres ungekürzt; jeder Tag ab dem 16. kürzt die Pauschale des Monats, in dem er liegt,
um ein Dreißigstel. Ergebnis: die Zahl der Dreißigstel, die bleiben. Mehr als 30 gekürzte Tage in einem Monat: `none`
(der Text sagt dazu nichts). -/
def kuerzungstage (tageVorMonat tageImMonat : Nat) : Nat :=
  tageImMonat - (if tageVorMonat ≥ 15 then 0 else min tageImMonat (15 - tageVorMonat))

def pauschaleDreissigstel (tageVorMonat tageImMonat : Nat) : Option Nat :=
  if kuerzungstage tageVorMonat tageImMonat ≤ 30 then some (30 - kuerzungstage tageVorMonat tageImMonat) else none

/-- Betrag der Pauschale in Cent: der Anteil in Dreißigsteln von `satzCent`, ohne Runden. -/
def pauschaleBetrag (satzCent tageVorMonat tageImMonat : Nat) : Option Nat :=
  (pauschaleDreissigstel tageVorMonat tageImMonat).bind fun k =>
    if (satzCent * k) % 30 = 0 then some (satzCent * k / 30) else none

theorem pauschaleDreissigstel_15 : pauschaleDreissigstel 0 15 = some 30 := by decide

theorem pauschaleDreissigstel_16 : pauschaleDreissigstel 0 16 = some 29 := by decide

/-- Im Monat mit fünf Tagen nach dem 35. Tag des Jahres ist die Pauschale um fünf Dreißigstel gekürzt; ein Monat mit 31 gekürzten
Tagen gibt `none`. -/
theorem pauschaleDreissigstel_monat :
    pauschaleDreissigstel 35 5 = some 25 ∧ pauschaleDreissigstel 20 31 = none := by
  decide

example : pauschaleBetrag 3000 35 5 = some 2500 := by decide

/-! ## § 13 Abs 2 und § 14 Abs 6: Zuteilungs- und Trennungsgebühr -/

/-- **§ 13 Abs 2 Satz 1 und 2:** Anteil in v. H. des vollen Satzes am `tag` (ab 1, Lesart: Ankunftstag ist Tag 1):
die ersten 30 Tage 100, ab dem 31. Tag 50 v. H. -/
def zuteilungsProzent (tag : Nat) : Nat :=
  if tag ≤ 30 then 100 else 50

theorem zuteilungsProzent_30_31 : zuteilungsProzent 30 = 100 ∧ zuteilungsProzent 31 = 50 := by
  decide

/-- **§ 14 Abs 6 Sätze 1 und 2:** Trennungsgebühr in v. H. am `tag`. Sie gebührt nur, wenn `anspruchErfuellt` gilt (verheiratet,
Anspruch auf Übersiedlungsgebühren, doppelter Haushalt bis zur zumutbaren Wohnung: Eingabe) und `innerhalbSechsMonate` (die
Zeit ist nicht über „längstens jedoch für sechs Monate“ hinaus; Zählweise nicht im Gesetz, Eingabe). Sonst `0`. -/
def trennungsProzent (anspruchErfuellt innerhalbSechsMonate : Bool) (tag : Nat) : Nat :=
  if anspruchErfuellt && innerhalbSechsMonate then zuteilungsProzent tag else 0

example : trennungsProzent true true 31 = 50 := by decide

example : trennungsProzent true false 5 = 0 := by decide

/-- **§ 13 Abs 3 und § 14 Abs 6 Satz 3:** Statt der Zuteilungs- oder Trennungsgebühr gebührt die halbe Tagesgebühr (und der
Fahrtkostenersatz), wenn die Fahrzeit für Hin und Zurück zusammen höchstens zwei Stunden beträgt und die Rückfahrt keine
ununterbrochene elfstündige Ruhezeit verhindert. Die Fahrzeit ist Eingabe in Minuten. Das Ergebnis `true` ersetzt die
Zuteilungsgebühr. -/
def kurzeFahrtStattZuteilung (fahrzeitHinUndZurueckMinuten : Nat) (ruhezeitVerhindert : Bool) : Bool :=
  decide (fahrzeitHinUndZurueckMinuten ≤ 120) && !ruhezeitVerhindert

theorem kurzeFahrt_grenze :
    kurzeFahrtStattZuteilung 120 false = true ∧ kurzeFahrtStattZuteilung 121 false = false := by
  decide

/-! ## § 16: Fristen der Rechnungslegung -/

/-- Monate als fortlaufende Zahl: Jahr mal zwölf plus Monat minus eins. -/
def monatsIndex (jahr monat : Nat) : Nat :=
  jahr * 12 + (monat - 1)

/-- **§ 16 Abs 1 Satz 1 und Abs 2 Satz 1:** Die Frist endet am Ende des dritten Kalendermonats nach dem Monat `monat`
(der Beendigung der Dienstreise bzw. dem Zuteilungsmonat). -/
def fristEndeMonat (monat : Nat) : Nat :=
  monat + 3

/-- Ergebnis einer Fristprüfung. `nichtGeregelt` ist weder ‚rechtzeitig‘ noch ‚verspätet‘: der Text sagt dazu nichts, oder die
Hemmung 2020 ist nicht geprüft. -/
inductive Fristergebnis where
  | rechtzeitig
  | verspaetet
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Zeitraum von `von` bis `bis` (Monatsindex) berührt März oder April 2020. Konservativ nach Monaten; die Hemmung
selbst ist nicht geprüft (siehe Kopf). -/
def beruehrtFruehjahr2020 (von bis : Nat) : Bool :=
  decide (von ≤ monatsIndex 2020 4) && decide (monatsIndex 2020 3 ≤ bis)

/-- **§ 16 Abs 1:** Die Reiserechnung ist fristgerecht, wenn sie im Monat `eingereicht` (Monatsindex) spätestens im Monat der
Frist liegt. `stichtag` ist der Monatsindex der Beendigung der Dienstreise; `fristEndeWerktag` sagt, ob der letzte Tag dieses
dritten Monats ein Werktag ist (Eingabe). Im Folgemonat eingereicht: `verspaetet` nur, wenn der letzte Tag ein Werktag war;
sonst `nichtGeregelt` (Verschiebung nicht geregelt). Erst im übernächsten Monat ist es `verspaetet`. Vor der Beendigung
eingereicht: `nichtGeregelt` (Vorschuss, § 16 Abs 3). Vor Jänner 2012 und bei einem Zeitraum, der März oder April 2020 berührt:
`nichtGeregelt`. -/
def fristergebnis (stichtag eingereichtMonat : Nat) (fristEndeWerktag : Bool) : Fristergebnis :=
  if stichtag < monatsIndex 2012 1 then .nichtGeregelt
  else if eingereichtMonat < stichtag then .nichtGeregelt
  else if beruehrtFruehjahr2020 stichtag (fristEndeMonat stichtag) then .nichtGeregelt
  else if eingereichtMonat ≤ fristEndeMonat stichtag then .rechtzeitig
  else if eingereichtMonat = fristEndeMonat stichtag + 1 then
    (if fristEndeWerktag then .verspaetet else .nichtGeregelt)
  else .verspaetet

/-- **§ 16 Abs 2:** Die Zuteilungs- oder Trennungsgebühr für den Monat `stichtag` ist nach dem Ablauf dieses Kalendermonats
geltend zu machen. Im selben Monat oder früher eingereicht: `nichtGeregelt`, nicht ‚verspätet‘ (Lesart, siehe Kopf). -/
def zuteilungsFrist (stichtag eingereichtMonat : Nat) (fristEndeWerktag : Bool) : Fristergebnis :=
  if stichtag < eingereichtMonat then fristergebnis stichtag eingereichtMonat fristEndeWerktag else .nichtGeregelt

theorem fristEndeMonat_jahreswechsel :
    fristEndeMonat (monatsIndex 2027 11) = monatsIndex 2028 2 := by
  decide

/-- Eine Reise im März 2027 ist bis Ende Juni 2027 rechtzeitig angezeigt. Im Juli 2027 ist es `verspaetet`, wenn der 30. Juni ein
Werktag ist, sonst `nichtGeregelt`. -/
theorem fristergebnis_maerz :
    fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 6) true = .rechtzeitig ∧
      fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 7) true = .verspaetet ∧
      fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 7) false = .nichtGeregelt ∧
      fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 8) false = .verspaetet := by
  decide

/-- Eine Reise im Jänner 2020 gibt wegen der Frist im April 2020 `nichtGeregelt`. -/
example : fristergebnis (monatsIndex 2020 1) (monatsIndex 2020 5) true = .nichtGeregelt := by decide

example : fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 2) true = .nichtGeregelt := by decide

example : zuteilungsFrist (monatsIndex 2027 3) (monatsIndex 2027 3) true = .nichtGeregelt := by decide

end AustrianLawLean.TirolRGV.Reisegebuehr
