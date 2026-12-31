import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Aufwertung und Anpassung, Abgabenfreiheit, Strafen und Zuschläge (§§ 108 bis 115 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 108 (`NOR40248131`), § 108a
(`NOR40114513`), § 108c (`NOR12093577`), § 108f (`NOR40190813`), § 108g (`NOR40110965`), § 108i (`NOR40248133`), § 810 (`NOR40269758`), § 824 (`NOR40279637`), § 108k (`NOR40248132`), § 108l
(`NOR40021948`), § 109 (`NOR40211062`), § 110 (`NOR40211063`), § 111 (`NOR40223710`), § 111a (`NOR40264385`), § 112 (`NOR40172557`),
§ 112a (`NOR40154295`), § 113 (`NOR40260732`), § 114 (`NOR40206236`), § 115 (`NOR40172567`); Vorfassung zu § 113 `NOR40172558` (historisch).
§ 108i ist 2026 bis 2028 nicht anzuwenden (§ 810 Abs 5, § 824 Abs 3).
§ 108 gilt in dieser Fassung bis 31. Dezember 2026 (ab 1. Jänner 2027 die neue, hier nicht gerechnet), § 113 ab 29. März 2024.

Werte 2027: BGBl. II Nr. 386/2026 (Aufwertungszahl 1,046; Säumniszuschläge § 114 Abs 2 73 €, Abs 3 5 €, 13 €, 19 €, 73 €),
https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html.

Zitate:
* **§ 111 Abs 2 ASVG:** „mit Geldstrafe von 730 € bis zu 2 180 €, im Wiederholungsfall von 2 180 € bis zu 5 000 €,“ „bei erstmaligem ordnungswidrigen Handeln nach Abs. 1 die Geldstrafe bis auf 365 € herabsetzen, wenn das Verschulden geringfügig und die Folgen unbedeutend sind.“
* **§ 113 Abs 1 und 2 ASVG:** „können nach einer unmittelbaren Betretung Beitragszuschläge vorgeschrieben werden, wenn die Anmeldung zur Pflichtversicherung entgegen § 33 Abs. 1 nicht vor Arbeitsantritt erstattet wurde.“ „Bei einer Betretung durch andere Organe ist ausschließlich der Teilbetrag für die gesonderte Bearbeitung vorzuschreiben.“
* **§ 114 Abs 6a ASVG:** „so sind damit alle diesbezüglichen Meldeverstöße pauschal abgegolten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 5. 7. 2023, Ro 2022/08/0009** (`ECLI:AT:VWGH:2023:RO2022080009.J05`): »Da den im Rahmen der Verkehrspolizei tätigen Organen des öffentlichen Sicherheitsdienstes keine Prüfbefugnisse im Rahmen des ASVG oder des PLABG 2018 (oder sonst unter der Verantwortung der ÖGK) zukommen, handelt es sich bei einer Betretung durch diese Organe somit um keine Betretung im Sinn des § 111a ASVG, die zur Vorschreibung eines Beitragszuschlags im Umfang auch des Beitragsteils für den Prüfeinsatz nach § 113 Abs. 2 ASVG ermächtigt.«
* **VwGH 29. 4. 2021** (Rechtssatz zu § 113 ASVG, `ECLI:AT:VWGH:2021:RA2021080046.L01`): »kommt es für seine Vorschreibung nicht auf das subjektive Verschulden des Dienstgebers (bzw. des vertretungsbefugten Organs), sondern nur darauf an, dass objektiv ein Meldeverstoß verwirklicht wurde«
* **VfGH G407/2016 ua** (`ECLI:AT:VFGH:2017:G407.2016`): Ein Beitragszuschlag nach § 113 ASVG ist keine Strafe im Sinne der strafrechtlichen Anklage (Inhalt nach `EMRK.FairesVerfahren`, nicht neu gelesen).

Zu §§ 111 bis 112a und 115 ist nach der Norm (Justiz) nichts verzeichnet (null Treffer); §§ 108 bis 110 nur wenige Sätze zu anderen Fragen. VwGH zu § 113: die ersten zehn von 335 Rechtssätzen gesehen. VwGH zu §§ 111 und 114 nicht abgefragt.

## Spannungen

### Pflicht oder Ermessen beim Beitragszuschlag

**Art:** Novelle
**Wortlaut:** § 113 Abs 1 (seit 29. März 2024): „können nach einer unmittelbaren Betretung Beitragszuschläge vorgeschrieben werden“.
**Rechtsprechung:** VwGH Ro 2022/08/0009 (`ECLI:AT:VWGH:2023:RO2022080009.J02`, zur früheren Fassung): »Ein Beitragszuschlag gemäß § 113 Abs. 1 ASVG ist immer dann vorzuschreiben, wenn ein Dienstnehmer entgegen § 33 Abs. 1 ASVG nicht vor Arbeitsantritt zur Pflichtversicherung angemeldet wurde.«
**Modell:** Gerechnet wird der geltende Wortlaut: ohne unmittelbare Betretung kein Zuschlag, mit ihr eine Befugnis. Für Verstöße vor dem 29. März 2024 gibt das Modell keine Antwort.

**Weitere Wortlautfrage**

* § 111 Abs 2 nennt die §§ 20 und 21 VStG; unter § 21 VStG liefert die RIS-Abfrage der geltenden Fassung nichts (Abfrage vom 29. Dezember 2026).

## Annahmen und Lesarten

* Die Aufwertungszahl und die Beträge sind kaufmännisch gerundet; der Text sagt nur ‚auf drei Dezimalstellen‘ bzw. ‚auf Cent‘ zu runden.
* Der Anpassungsfaktor, die Aufwertungsfaktoren und die Beitragsgrundlagen sind Eingaben. Faktoren in Tausendsteln.
* Die Säumniszuschläge gibt es nur für die kundgemachten Jahre 2025 bis 2027; sonst keine Antwort.
* Das ‚Fünffache der Höchstbeitragsgrundlage‘ (§ 114 Abs 6a) ist mit der täglichen Höchstbeitragsgrundlage (§ 45 Abs 1) gerechnet.
* ‚Verjährungsfrist‘ des § 111 Abs 3 ist als Frist der Verfolgungsverjährung gelesen; Beginn und Strafbarkeitsverjährung nach § 31 VStG.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p108/abs1: Auftrag an den Bundesminister, die Werte jährlich zu ermitteln und kundzumachen: Behördenpflicht.
* @nicht-modelliert 10008147/p810/abs3: Geringfügigkeitsgrenze 2026; gerechnet in `ASVG.Pflichtversicherung.grenze2026`.
* @nicht-modelliert 10008147/p824/abs2: Inkrafttreten anderer Bestimmungen mit 1. Jänner 2027.
* @nicht-modelliert 10008147/p824/abs2a: Geringfügigkeitsgrenze 2027; gerechnet in `ASVG.Pflichtversicherung.grenze2027`.
* @nicht-modelliert 10008147/p108/abs3/satz1: Höchstbeitragsgrundlage: gerechnet in `ASVG.Beitragsgrundlage`.
* @nicht-modelliert 10008147/p108/abs3/satz2: Dieselbe Höchstbeitragsgrundlage der Folgejahre.
* @nicht-modelliert 10008147/p108/abs3/satz3: Rundung der Höchstbeitragsgrundlage, in `ASVG.Beitragsgrundlage`.
* @nicht-modelliert 10008147/p108/abs2/satz1: Definition der Aufwertungszahl als Veränderung der durchschnittlichen Beitragsgrundlage; gerechnet in § 108a (`aufwertungszahl`).
* @nicht-modelliert 10008147/p108/abs4/satz3: Anfügen eines weiteren Faktors an die Reihe: Fortschreibung einer Tabelle, die nur die Kundmachung enthält.
* @nicht-modelliert 10008147/p108/abs4/satz4: Zweck der Aufwertungsfaktoren; gerechnet wird in den Modulen zur Bemessungsgrundlage.
* @nicht-modelliert 10008147/p108/abs5/satz1: Zuständigkeit und Termin der Verordnung des Bundesministers: Verordnungsermächtigung.
* @nicht-modelliert 10008147/p108/abs5/satz2: Zustimmung der Bundesregierung.
* @nicht-modelliert 10008147/p108/abs6/satz3: Anmerkung im RIS.
* @nicht-modelliert 10008147/p114/abs8/satz2: Anmerkung im RIS mit früheren Werten.
* @nicht-modelliert 10008147/p108a/abs1/satz4: Anmerkung im RIS.
* @nicht-modelliert 10008147/p108a/abs2/satz1: Welche Beiträge und Versichertenzahlen heranzuziehen sind: Erhebungsvorschrift, die Grundlagen sind Eingabe.
* @nicht-modelliert 10008147/p108a/abs2/satz3: Anmerkung im RIS mit früheren Werten.
* @nicht-modelliert 10008147/p108c/t1/satz1: Historische Tabelle der Aufwertungsfaktoren 1993.
* @nicht-modelliert 10008147/p108c/t1/satz2: Teil dieser Tabelle.
* @nicht-modelliert 10008147/p108f/abs1: Festsetzung des Anpassungsfaktors durch Verordnung; gerechnet ist nur der Richtwert.
* @nicht-modelliert 10008147/p108f/abs3/satz2: Arithmetisches Mittel der Jahresinflationsraten: in `richtwert` enthalten.
* @nicht-modelliert 10008147/p108k/t1: Anpassung von Amts wegen: Verfahrensregel, kein Antrag nötig.
* @nicht-modelliert 10008147/p108l/abs1: Wert für 1992.
* @nicht-modelliert 10008147/p108l/abs2: Wert für 1992.
* @nicht-modelliert 10008147/p108l/abs3: Wert für 1992.
* @nicht-modelliert 10008147/p109/t1/satz2: Verweis auf das Körperschaftsteuergesetz.
* @nicht-modelliert 10008147/p110/abs1/z1: Liegenschafts- und Sachgeschäfte zwischen Trägern und Ersatzansprüche: betrifft nur die Träger.
* @nicht-modelliert 10008147/p110/abs1/z2/litb: Liegenschaftsgeschäfte der Träger.
* @nicht-modelliert 10008147/p110/abs1/z3: Bildung der Verwaltungskörper: Organisationsvorschrift.
* @nicht-modelliert 10008147/p110/abs1/satz1: Anmerkung im RIS.
* @nicht-modelliert 10008147/p110/abs4: Disziplinarverfahren der Bediensteten der Träger.
* @nicht-modelliert 10008147/p111/abs4: Anzeigepflicht der Träger und Abgabenbehörden: Behördenpflicht.
* @nicht-modelliert 10008147/p111/abs5: Örtliche Zuständigkeit nach dem Sitz des Betriebs.
* @nicht-modelliert 10008147/p115/abs1: Zuständiger Versicherungsträger für die Vorschreibung: Zuständigkeitsregel.
* @nicht-modelliert 10008147/p115/abs2/satz1: Schlüsselmäßige Aufteilung der Zuschläge auf die Träger nach Beitragsrückstand: Innenverrechnung.
* @nicht-modelliert 10008147/p115/abs3: Sinngemäße Geltung der §§ 83 und 112 Abs 3 für Vorschreibung und Eintreibung: Verweis.
* Die Unterbrechung von Fristen im Jahr 2020 (COVID-19-Gesetzgebung) ist in der Verjährung nach § 111 Abs 3 nicht gerechnet.
-/

-- Modultabelle: §§ 108 bis 115 ASVG (Aufwertung, Abgabenfreiheit, Strafrahmen, Beitrags- und Säumniszuschläge), VwGH Ro 2022/08/0009 | `asvg_beitragszuschlag_nur_nach_betretung`, `asvg_saeumniszuschlag_2027`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Zuschlaege113

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Aufwertung und Anpassung (§§ 108 bis 108i) -/

/-- § 108a Abs 1: Aufwertungszahl in Tausendsteln: Ausgangsjahr durch Vergleichsjahr, kaufmännisch auf drei Stellen, nie unter 1.
    @key 10008147/p108a/abs1/satz1
    @key 10008147/p108a/abs1/satz2
    @key 10008147/p108a/abs1/satz3 -/
def aufwertungszahl (ausgangsjahr vergleichsjahr : Nat) : Option Nat :=
  if vergleichsjahr = 0 then none else some (max 1000 ((2000 * ausgangsjahr + vergleichsjahr) / (2 * vergleichsjahr)))

/-- § 108a Abs 2 Satz 2: monatliche durchschnittliche Beitragsgrundlage auf Cent (Beträge in Zehntel Cent je Person).
    @key 10008147/p108a/abs2/satz2 -/
def aufCent (zehntelCent : Nat) : Nat := (zehntelCent + 5) / 10

/-- § 108 Abs 6 Satz 1 und 2: fester Betrag (Cent) vervielfacht mit Aufwertungszahl oder Anpassungsfaktor (Tausendstel), auf Cent gerundet.
    @key 10008147/p108/abs6/satz1
    @key 10008147/p108/abs6/satz2 -/
def festerBetrag (betrag faktorTausendstel : Nat) : Nat := (betrag * faktorTausendstel + 500) / 1000

/-- § 108 Abs 2 Satz 2, Abs 5 Satz 3: Womit wird erhöht? Höchstbeitragsgrundlage und Beträge für die Beitragsberechnung mit der Aufwertungszahl, Renten,
    Pensionen und leistungsbezogene Beträge mit dem Anpassungsfaktor, soweit nichts anderes bestimmt ist.
    @key 10008147/p108/abs2/satz2
    @key 10008147/p108/abs5/satz3 -/
def faktorFuer (beitragsbetrag : Bool) (aufwertungszahlTausendstel anpassungsfaktorTausendstel : Nat) : Nat :=
  if beitragsbetrag then aufwertungszahlTausendstel else anpassungsfaktorTausendstel

/-- § 108 Abs 4 Satz 1 und 2: neuer Aufwertungsfaktor (Tausendstel): der bisherige mal dem Anpassungsfaktor des Vorjahres, auf drei Stellen.
    @key 10008147/p108/abs4/satz1
    @key 10008147/p108/abs4/satz2 -/
def aufwertungsfaktor (bisherigTausendstel anpassungsfaktorTausendstel : Nat) : Nat :=
  (bisherigTausendstel * anpassungsfaktorTausendstel + 500) / 1000

/-- § 108f Abs 2 und 3: Richtwert (Tausendstel) aus den zwölf Jahresinflationsraten (in Zehntel Prozent, auch negativ) bis zum Juli vor dem
    Anpassungsjahr; `none` bei anderer Zahl von Werten.
    @key 10008147/p108f/abs2/satz1
    @key 10008147/p108f/abs2/satz2
    @key 10008147/p108f/abs3/satz1 -/
def richtwert (ratenZehntelProzent : List Int) : Option Int :=
  if ratenZehntelProzent.length = 12 then some (1000 + (ratenZehntelProzent.sum + 6) / 12) else none

/-- § 108g Abs 1 bis 3: Rente der Unfallversicherung nach der Anpassung am 1. Jänner: nur wenn der Versicherungsfall davor eintrat, ohne
    Kinderzuschüsse und vor Ruhensbestimmungen; die Kinderzuschüsse kommen dazu.
    @key 10008147/p108g/abs1
    @key 10008147/p108g/abs2/satz1
    @key 10008147/p108g/abs2/satz2
    @key 10008147/p108g/abs3 -/
def renteNachAnpassung (versicherungsfallVorJaenner : Bool) (renteOhneKz kinderzuschuesse faktorTausendstel : Nat) : Nat :=
  (if versicherungsfallVorJaenner then festerBetrag renteOhneKz faktorTausendstel else renteOhneKz) + kinderzuschuesse

/-- § 108g Abs 4 bis 6: andere Geldleistungen nach Bemessungsgrundlage und die Bemessungsgrundlage selbst, jährlich auf dem Vorjahresbetrag
    aufbauend (in den Fällen des § 180 ab der Neufeststellung; Faktoren je Jahr).
    @key 10008147/p108g/abs4
    @key 10008147/p108g/abs5
    @key 10008147/p108g/abs6/satz1
    @key 10008147/p108g/abs6/satz2 -/
def bemessungFortgeschrieben (betrag : Nat) (faktorenSeitFeststellung : List Nat) : Nat :=
  faktorenSeitFeststellung.foldl festerBetrag betrag

/-- Art der Leistung bei der Anpassung nach § 108i. -/
inductive KrankenLeistung where
  | rehageld
  | wiedereingliederungsgeld
  | krankengeld
  | krankengeld141Abs5
  | krankengeldAlvg41
  deriving DecidableEq, Repr

/-- § 108i mit § 774 Satz 2, § 810 Abs 5 und § 824 Abs 3: Wird die Bemessungsgrundlage zum 1. Jänner des Jahres `jahr` mit dem Anpassungsfaktor
    vervielfacht? Die Anpassung erfolgt erstmalig zum 1. Jänner 2023 (vorher `none`: hier nicht gerechnet); 2026 und 2027 (§ 810 Abs 5) und 2028 (§ 824 Abs 3) ist § 108i
    nicht anzuwenden. Sonst: wenn der Bemessungszeitraum im Vorjahr liegt; Krankengeld nur nach Satzung, nicht nach § 141 Abs 5 und § 41 Abs 1 AlVG.
    @key 10008147/p108i/abs1/satz1
    @key 10008147/p108i/abs1/satz2
    @key 10008147/p108i/abs2
    @key 10008147/p774/t1/satz2
    @key 10008147/p810/abs5
    @key 10008147/p824/abs3 -/
def angepasst (jahr : Nat) (art : KrankenLeistung) (bemessungImVorjahr satzungKg : Bool) : Option Bool :=
  if jahr < 2023 then none
  else if jahr = 2026 ∨ jahr = 2027 ∨ jahr = 2028 then some false
  else some (bemessungImVorjahr && (match art with
    | .rehageld => true
    | .wiedereingliederungsgeld => true
    | .krankengeld => satzungKg
    | _ => false))

/-- **Satz (Aussetzung 2026 bis 2028):** Für jede Leistung und jede Eingabe: 2026, 2027 und 2028 wird nicht angepasst. -/
theorem asvg_108i_ausgesetzt (art : KrankenLeistung) (v s : Bool) :
    angepasst 2026 art v s = some false ∧ angepasst 2027 art v s = some false ∧ angepasst 2028 art v s = some false := by
  simp [angepasst]

/-- Beispiele: vor und nach der Aussetzung wird angepasst. -/
theorem asvg_108i_grenzjahre :
    angepasst 2022 .rehageld true false = none ∧ angepasst 2023 .rehageld true false = some true ∧
    angepasst 2025 .rehageld true false = some true ∧ angepasst 2029 .rehageld true false = some true ∧
    angepasst 2025 .krankengeld true false = some false ∧ angepasst 2025 .rehageld false true = some false := by decide

/-! ## Abgabenfreiheit (§§ 109, 110) -/

/-- § 109 Satz 1: Versicherungsträger und Dachverband sind von Stempel- und Rechtsgebühren persönlich befreit.
    @key 10008147/p109/t1/satz1 -/
def persoenlichGebuehrenfrei (istTraegerOderDachverband istStempelOderRechtsgebuehr : Bool) : Bool :=
  istTraegerOderDachverband && istStempelOderRechtsgebuehr

/-- § 110 Abs 1 Z 2 lit a, Z 4 und Abs 3: Sind Schriften und Amtshandlungen zur Durchführung der Versicherung oder Kostenbeteiligungen von den bundesrechtlich geregelten
    Abgaben und den Bundesverwaltungsabgaben frei (nicht von Landes- oder Gemeindeabgaben)?
    Eine Urkunde nur, solange sie dafür verwendet wird; bei anderem Gebrauch ist nachzuentrichten. Andere Fälle entscheidet diese Funktion nicht.
    @key 10008147/p110/abs1/z2/satz1
    @key 10008147/p110/abs1/z2/lita
    @key 10008147/p110/abs1/z4
    @key 10008147/p110/abs3/satz1
    @key 10008147/p110/abs3/satz2 -/
def versicherungsSchriftFrei (durchfuehrungDerVersicherung kostenbeteiligung andererGebrauch : Bool) : Option Bool :=
  if kostenbeteiligung then some true
  else if durchfuehrungDerVersicherung then some (!andererGebrauch)
  else none

/-! ## Strafen (§§ 111 bis 112a) -/

/-- § 111 Abs 1: die Verstöße. -/
inductive Verstoss where
  | anmeldungOderAnzeige
  | meldungsabschrift
  | auskunft
  | einsicht
  | ausweis
  | auskunftAnBedienstete
  deriving DecidableEq, Repr

/-- § 111 Abs 1: Wer handeln kann: Dienstgeber und nach § 36 Meldepflichtige, nach § 42 Abs 1 Auskunftspflichtige, Bevollmächtigte nach § 35 Abs 3.
    Der Verstoß muss gegen die Vorschriften des Gesetzes begangen sein.
    @key 10008147/p111/abs1/satz1
    @key 10008147/p111/abs1/z1
    @key 10008147/p111/abs1/z2
    @key 10008147/p111/abs1/z3
    @key 10008147/p111/abs1/z4
    @key 10008147/p111/abs1/z5
    @key 10008147/p111/abs1/z6 -/
def ordnungswidrig (taeterkreis : Bool) (_v : Verstoss) (entgegenGesetz : Bool) : Bool := taeterkreis && entgegenGesetz

/-- § 111 Abs 2: Strafrahmen in Cent (Mindest- und Höchstbetrag); Wiederholungsfall höher; `none`, wenn die Tat gerichtlich strafbar oder anderswo
    strenger bedroht ist (dann gilt jene Strafe).
    @key 10008147/p111/abs2/satz1
    @key 10008147/p111/abs2/strich1
    @key 10008147/p111/abs2/s1/satz1 -/
def strafrahmen (wiederholung anderswoStrenger : Bool) : Option (Nat × Nat) :=
  if anderswoStrenger then none
  else some (if wiederholung then (218000, 500000) else (73000, 218000))

/-- § 111 Abs 2 Strich 2: Ersatzfreiheitsstrafe bis zwei Wochen, nur bei Uneinbringlichkeit (Höchstzahl der Tage).
    @key 10008147/p111/abs2/strich2 -/
def ersatzfreiheitTage (uneinbringlich : Bool) : Nat := if uneinbringlich then 14 else 0

/-- § 111 Abs 2 Schlussteil: Untergrenze der Geldstrafe (Cent). Bei erstmaligem Verstoß mit geringfügigem Verschulden und unbedeutenden Folgen darf
    sie bis auf 365 € herabgesetzt werden. ‚Unbeschadet‘ bleibt § 20 VStG: Überwiegen die Milderungsgründe beträchtlich oder handelt ein Jugendlicher
    (`milderung20`), kann die Mindeststrafe (730 €, im Wiederholungsfall 2 180 €) bis zur Hälfte unterschritten werden. Ob sich beide Herabsetzungen
    stapeln, ist nicht entschieden. An die Stelle des § 21 VStG ist § 45 Abs 1 Z 4 VStG getreten (Einstellung oder Ermahnung,
    `VStG.SpruchEinstellung44a`); dann gibt es gar keine Strafe, das rechnet diese Funktion nicht. `none`, wenn es an einer offenen Wertung hängt.
    @key 10008147/p111/abs2/s1/satz2 -/
def mindeststrafe (erstmalig : Bool) (verschuldenGering folgenUnbedeutend milderung20 : Wertung) : Option Nat :=
  let w := if erstmalig then Wertung.oder (Wertung.und verschuldenGering folgenUnbedeutend) milderung20 else milderung20
  match w with
  | ja => some (if erstmalig then 36500 else 109000)
  | nein => some (if erstmalig then 73000 else 218000)
  | offen => none

/-- § 111 Abs 3: Die Verjährungsfrist von einem Jahr ist die Frist für die erste Verfolgungshandlung (Lesart). Eine Verfolgungshandlung in diesem Jahr
    schließt die Verfolgungsverjährung aus; die Strafbarkeit verjährt dann erst nach drei Jahren (§ 31 Abs 2 VStG, `VStG.Verjaehrung.pruefe`).
    @key 10008147/p111/abs3 -/
def verjaehrung (kalender : Option AustrianLawLean.AVG.Fristen.Kalender) (tat : AustrianLawLean.VStG.Verjaehrung.Tat) (nichtEingerechnet : Nat)
    (verfolgungshandlungen : List AustrianLawLean.AVG.Fristen.Tag) (erlassen : AustrianLawLean.AVG.Fristen.Tag) : AustrianLawLean.VStG.Verjaehrung.Ausgang :=
  AustrianLawLean.VStG.Verjaehrung.pruefe kalender tat nichtEingerechnet verfolgungshandlungen erlassen

/-- Parteien neben dem Beschuldigten. -/
inductive Partei where
  | abgabenbehoerde
  | versicherungstraeger
  deriving DecidableEq, Repr

/-- § 111a Abs 1 Satz 1 bis 4 und Abs 2: Parteien im Strafverfahren: die Abgabenbehörden (wenn sie festgestellt haben und nicht verzichtet), bei deren
    Verzicht der Träger, dazu der Träger, der angezeigt hat.
    @key 10008147/p111a/abs1/satz1
    @key 10008147/p111a/abs1/satz2
    @key 10008147/p111a/abs1/satz3
    @key 10008147/p111a/abs2 -/
def parteien (abgabenbehoerdeHatFestgestellt verzichtAusdruecklichGegenBvb traegerHatAngezeigt : Bool) : List Partei :=
  (if abgabenbehoerdeHatFestgestellt && !verzichtAusdruecklichGegenBvb then [.abgabenbehoerde] else []) ++
  (if (abgabenbehoerdeHatFestgestellt && verzichtAusdruecklichGegenBvb) || traegerHatAngezeigt then [.versicherungstraeger] else [])

/-- § 111a Abs 1 Satz 4: Der Verzicht unterbricht die Verfahrensfristen: die Frist läuft ab dem Verzicht neu.
    @key 10008147/p111a/abs1/satz4 -/
def fristNeubeginn (fristbeginn : Datum) (verzicht : Option Datum) : Datum := verzicht.getD fristbeginn

/-- § 112 Abs 1 und 2: Gilt der Strafrahmen des § 111 auch? Für verspätete Bestätigungen nach § 361 Abs 3, verweigertes Betreten durch Organe der
    Unfallversicherung und sonstige Melde-, Anzeige- und Auskunftspflichtige.
    @key 10008147/p112/abs1/satz1
    @key 10008147/p112/abs1/satz2
    @key 10008147/p112/abs2 -/
def strafeNach111Entsprechend (bestaetigung361Versaeumt betretenVerweigert sonstigeMeldepflichtVerletzt : Bool) : Bool :=
  bestaetigung361Versaeumt || betretenVerweigert || sonstigeMeldepflichtVerletzt

/-- § 112 Abs 3: Für eine gegen einen Bevollmächtigten verhängte Geldstrafe haftet der Dienstgeber zur ungeteilten Hand (Cent).
    @key 10008147/p112/abs3 -/
def dienstgeberHaftet (geldstrafe : Nat) (gegenBevollmaechtigten : Bool) : Nat := if gegenBevollmaechtigten then geldstrafe else 0

/-- § 112a: Strafrahmen (Cent) für die Verletzung der Auskunfts- und Einsichtspflichten nach § 67a Abs 8, 8a oder 9.
    @key 10008147/p112a/t1 -/
def strafrahmen112a (wiederholung anderswoStrenger : Bool) : Option (Nat × Nat) :=
  if anderswoStrenger then none
  else some (if wiederholung then (200000, 2000000) else (100000, 1000000))

/-! ## Beitragszuschlag (§ 113) -/

/-- Wer bei der unmittelbaren Betretung angetroffen hat. -/
inductive Betretung where
  | pruefOrgan
  | anderesOrgan
  | keine
  deriving DecidableEq, Repr

/-- § 113 gilt in dieser Fassung ab 29. März 2024. -/
def fassung113Beginn : Datum := ⟨2024, 3, 29⟩

/-- § 113 Abs 1 und 2: Höchstbeträge des Zuschlags (Cent), Bearbeitung je nicht vor Arbeitsantritt angemeldeter Person und Prüfeinsatz. Ohne unmittelbare
    Betretung oder ohne Verstoß ist er ausgeschlossen (`some (0, 0)`); vor dem 29. März 2024 keine Antwort. ‚Können‘: eine Befugnis.
    @key 10008147/p113/abs1
    @key 10008147/p113/abs2/satz1
    @key 10008147/p113/abs2/satz2
    @key 10008147/p113/abs2/satz3 -/
def zuschlag (tag : Datum) (nichtVorArbeitsantrittGemeldet : Bool) (betretung : Betretung) (personen : Nat) : Option (Nat × Nat) :=
  if Datum.lt tag fassung113Beginn then none
  else if !nichtVorArbeitsantrittGemeldet then some (0, 0)
  else some (match betretung with
    | .keine => (0, 0)
    | .pruefOrgan => (40000 * personen, 60000)
    | .anderesOrgan => (40000 * personen, 0))

/-- § 113 Abs 3: Wie weit darf der Träger den Zuschlag (Bearbeitung, Prüfeinsatz; Cent) herabsetzen? Er muss es nicht (‚kann‘), geschuldet bleibt
    höchstens der volle Betrag. Ergebnis ist die zulässige Untergrenze: bei erstmaliger verspäteter Anmeldung mit unbedeutenden Folgen entfällt die
    Bearbeitung und der Prüfeinsatz darf bis auf 300 € sinken, in besonders berücksichtigungswürdigen Fällen auch ganz entfallen. Dass Satz 2 die
    Voraussetzungen des Satzes 1 verlangt, ist eine Lesart. `none`, wenn es an einer offenen Wertung hängt.
    @key 10008147/p113/abs3/satz1
    @key 10008147/p113/abs3/satz2 -/
def zuschlagUntergrenze (betraege : Nat × Nat) (erstmaligUnbedeutend besondersBeruecksichtigungswuerdig : Wertung) : Option (Nat × Nat) :=
  match erstmaligUnbedeutend, besondersBeruecksichtigungswuerdig with
  | nein, _ => some betraege
  | offen, _ => none
  | ja, ja => some (0, 0)
  | ja, nein => some (0, min betraege.2 30000)
  | ja, offen => none

/-! ## Säumniszuschlag (§ 114) -/

/-- Kundgemachte Beträge in Cent: (Abs 2 und Abs 3 Satz 3, Abs 3 Satz 1 bis 5 Tage, 6 bis 10 Tage, 11 Tage bis Monatsende). -/
structure Betraege where
  grund : Nat
  bis5 : Nat
  bis10 : Nat
  bisMonatsende : Nat
  deriving DecidableEq, Repr

/-- § 114 Abs 4: Beträge je Beitragsjahr: 2025 und 2026 nach den Anmerkungen im RIS, 2027 nach BGBl. II Nr. 386/2026; sonst `none`.
    @key 10008147/p114/abs4/satz1
    @key 10008147/p114/abs4/satz2 -/
def betraege (jahr : Nat) : Option Betraege :=
  if jahr = 2025 then some ⟨6500, 500, 1100, 1700⟩
  else if jahr = 2026 then some ⟨7000, 500, 1200, 1800⟩
  else if jahr = 2027 then some ⟨7300, 500, 1300, 1900⟩
  else none

/-- § 114 Abs 1 bis 3: die Verstöße; `beitragsgrundlageSpaet` mit den Verspätungstagen, `nachMonatsende` ohne Meldung. -/
inductive Meldeverstoss where
  | anmeldungUeberSiebenTage
  | fehlendeDatenNichtMitMeldung
  | abmeldungNichtRechtzeitig
  | beitragsgrundlageSpaet (tage : Nat)
  | beitragsgrundlageNachMonatsende
  | aenderungNichtRechtzeitig
  deriving DecidableEq, Repr

/-- § 114 Abs 1 Z 1 bis 4 und 6, Abs 2 und 3: Zuschlag (Cent). Abs 3 Satz 4: Er entfällt, wenn für dieselbe verspätete Meldung schon nach Abs 2 einer
    angefallen ist.
    @key 10008147/p114/abs1/satz1
    @key 10008147/p114/abs1/z1
    @key 10008147/p114/abs1/z2
    @key 10008147/p114/abs1/z3
    @key 10008147/p114/abs1/z4
    @key 10008147/p114/abs1/z6
    @key 10008147/p114/abs2
    @key 10008147/p114/abs3/satz1
    @key 10008147/p114/abs3/satz2
    @key 10008147/p114/abs3/satz3
    @key 10008147/p114/abs3/satz4 -/
def saeumniszuschlag (jahr : Nat) (v : Meldeverstoss) (schonNachAbs2 : Bool) : Option Nat :=
  (betraege jahr).map fun b =>
    match v with
    | .anmeldungUeberSiebenTage => b.grund
    | .fehlendeDatenNichtMitMeldung => b.grund
    | .abmeldungNichtRechtzeitig => b.grund
    | .aenderungNichtRechtzeitig => b.grund
    | .beitragsgrundlageNachMonatsende => if schonNachAbs2 then 0 else b.grund
    | .beitragsgrundlageSpaet t =>
      if schonNachAbs2 || t == 0 then 0
      else if t ≤ 5 then b.bis5
      else if t ≤ 10 then b.bis10
      else b.bisMonatsende

/-- § 114 Abs 1 Z 5 und Abs 5: verspätete Berichtigung: Verzugszinsen nach § 59 Abs 1 (Eingabe in Cent), auf volle Euro kaufmännisch gerundet, nur bei
    zu niedrig gemeldetem Entgelt. Bei Vorschreibung nach § 58 Abs 4 (Abs 6) stattdessen fest 50 €: § 114 Abs 4 wertet nur die Beträge der
    Abs 2 und 3 auf.
    @key 10008147/p114/abs1/z5
    @key 10008147/p114/abs5
    @key 10008147/p114/abs6 -/
def berichtigungsZuschlag (verzugszinsen : Nat) (entgeltZuNiedrig vorschreibung58Abs4 : Bool) : Nat :=
  if vorschreibung58Abs4 then 5000
  else if entgeltZuNiedrig then (verzugszinsen + 50) / 100 * 100 else 0

/-- § 114 Abs 6a: Deckel je Beitragszeitraum und Träger für die Verstöße nach Z 2 bis 6: das Fünffache der (täglichen) Höchstbeitragsgrundlage.
    @key 10008147/p114/abs6a -/
def deckel (summeZ2bis6 hbgTag : Nat) : Nat := min summeZ2bis6 (5 * hbgTag)

/-- § 114 Abs 7: Der Träger darf ganz oder teilweise verzichten oder rückerstatten (nach Art des Verstoßes, wirtschaftlichen Verhältnissen,
    Verspätung und bisheriger Meldung); ob er es tut, ist Ermessen. Ergebnis: der höchstens geschuldete Betrag nach dem Nachlass.
    @key 10008147/p114/abs7 -/
def nachVerzicht (betrag nachlass : Nat) : Nat := betrag - min nachlass betrag

/-- § 114 Abs 8 Satz 1: Guthaben wegen zu hoch gemeldeten Entgelts dürfen bei verspäteter Berichtigung nicht gegen schon angefallene Verzugszinsen
    aufgerechnet werden (`none`: sonst nicht geregelt).
    @key 10008147/p114/abs8/satz1 -/
def guthabenGegenZinsen (verspaeteteBerichtigung : Bool) : Option Bool := if verspaeteteBerichtigung then some false else none

/-- § 115 Abs 2 Satz 2: Die Säumniszuschläge nach § 114 Abs 3, 5 und 6 fließen dem einhebenden Träger zu, die übrigen werden aufgeteilt (Abs 2 Satz 1).
    @key 10008147/p115/abs2/satz2 -/
def fliesstAnEinheber (ausAbs3Oder5Oder6 : Bool) : Option Bool := if ausAbs3Oder5Oder6 then some true else none

/-! ## Beispiele -/

/-- § 111 Abs 3 mit § 31 VStG: Ohne Verfolgungshandlung im ersten Jahr verjährt; mit einer solchen erst nach drei Jahren. -/
theorem asvg_verjaehrung111 :
    verjaehrung none { abgeschlossen := ⟨2027, 3, 1⟩ } 0 [] (AustrianLawLean.AVG.Fristen.tagNr 2028 6 1) = .verfolgungsverjaehrt ∧
    verjaehrung none { abgeschlossen := ⟨2027, 3, 1⟩ } 0 [AustrianLawLean.AVG.Fristen.tagNr 2027 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2028 6 1) = .nichtVerjaehrt ∧
    verjaehrung none { abgeschlossen := ⟨2027, 3, 1⟩ } 0 [AustrianLawLean.AVG.Fristen.tagNr 2027 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2030 6 1) = .strafbarkeitsverjaehrt ∧
    verjaehrung none { abgeschlossen := ⟨2027, 3, 1⟩ } 500 [AustrianLawLean.AVG.Fristen.tagNr 2027 9 1]
      (AustrianLawLean.AVG.Fristen.tagNr 2030 6 1) = .nichtVerjaehrt := by decide +kernel

theorem asvg_aufwertungszahl :
    aufwertungszahl 104600 100000 = some 1046 ∧ aufwertungszahl 99 100 = some 1000 ∧ aufwertungszahl 100 0 = none ∧
    aufCent 12345 = 1235 ∧ festerBetrag 7000 1046 = 7322 ∧ aufwertungsfaktor 1089 1046 = 1139 ∧
    faktorFuer true 1046 1029 = 1046 ∧ faktorFuer false 1046 1029 = 1029 := by decide

theorem asvg_richtwert_und_renten :
    richtwert [30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30] = some 1030 ∧ richtwert [30] = none ∧
    richtwert [-10, -10, -10, -10, -10, -10, -10, -10, -10, -10, -10, -10] = some 990 ∧
    renteNachAnpassung true 100000 5000 1029 = 107900 ∧ renteNachAnpassung false 100000 5000 1029 = 105000 ∧
    bemessungFortgeschrieben 100000 [1029, 1030] = 105987 ∧ angepasst 2025 .rehageld true false = some true ∧
    angepasst 2025 .wiedereingliederungsgeld true false = some true ∧ angepasst 2025 .krankengeld true true = some true ∧
    angepasst 2025 .krankengeld true false = some false ∧ angepasst 2025 .krankengeld141Abs5 true true = some false ∧
    angepasst 2025 .krankengeldAlvg41 true true = some false ∧ angepasst 2025 .rehageld false true = some false := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide,
    by decide, by decide⟩

theorem asvg_abgabenfrei :
    persoenlichGebuehrenfrei true true = true ∧ persoenlichGebuehrenfrei false true = false ∧ persoenlichGebuehrenfrei true false = false ∧
    versicherungsSchriftFrei true false false = some true ∧ versicherungsSchriftFrei true false true = some false ∧
    versicherungsSchriftFrei false true true = some true ∧ versicherungsSchriftFrei false false false = none := by decide

theorem asvg_strafrahmen :
    strafrahmen false false = some (73000, 218000) ∧ strafrahmen true false = some (218000, 500000) ∧ strafrahmen false true = none ∧
    mindeststrafe true ja ja nein = some 36500 ∧ mindeststrafe true ja nein nein = some 73000 ∧ mindeststrafe true offen ja nein = none ∧
    mindeststrafe true nein nein ja = some 36500 ∧ mindeststrafe false ja ja nein = some 218000 ∧ mindeststrafe false nein nein ja = some 109000 ∧
    mindeststrafe false nein nein offen = none ∧ ersatzfreiheitTage true = 14 ∧ ersatzfreiheitTage false = 0 ∧
    ordnungswidrig true .auskunft true = true ∧ ordnungswidrig false .auskunft true = false ∧
    strafrahmen112a false false = some (100000, 1000000) ∧ strafrahmen112a true false = some (200000, 2000000) ∧
    strafrahmen112a true true = none ∧ dienstgeberHaftet 100 true = 100 ∧ dienstgeberHaftet 100 false = 0 ∧
    strafeNach111Entsprechend false true false = true ∧ strafeNach111Entsprechend false false false = false := by decide +kernel

theorem asvg_parteien :
    parteien true false false = [.abgabenbehoerde] ∧ parteien true true false = [.versicherungstraeger] ∧
    parteien false false true = [.versicherungstraeger] ∧ parteien true false true = [.abgabenbehoerde, .versicherungstraeger] ∧
    parteien false false false = [] ∧ fristNeubeginn ⟨2027, 1, 1⟩ (some ⟨2027, 3, 1⟩) = ⟨2027, 3, 1⟩ ∧
    fristNeubeginn ⟨2027, 1, 1⟩ none = ⟨2027, 1, 1⟩ := by decide

/-- § 113: Ohne unmittelbare Betretung kein Zuschlag; mit Prüforganen 400 € je Person und 600 €, mit anderen Organen nur der Bearbeitungsteil. -/
theorem asvg_beitragszuschlag_nur_nach_betretung :
    zuschlag ⟨2027, 1, 4⟩ true .keine 3 = some (0, 0) ∧ zuschlag ⟨2027, 1, 4⟩ true .pruefOrgan 3 = some (120000, 60000) ∧
    zuschlag ⟨2027, 1, 4⟩ true .anderesOrgan 3 = some (120000, 0) ∧ zuschlag ⟨2027, 1, 4⟩ false .pruefOrgan 3 = some (0, 0) ∧
    zuschlag ⟨2024, 3, 28⟩ true .pruefOrgan 1 = none ∧ zuschlag ⟨2024, 3, 29⟩ true .pruefOrgan 1 = some (40000, 60000) ∧
    zuschlagUntergrenze (40000, 60000) ja nein = some (0, 30000) ∧ zuschlagUntergrenze (40000, 60000) ja ja = some (0, 0) ∧
    zuschlagUntergrenze (40000, 60000) nein ja = some (40000, 60000) ∧ zuschlagUntergrenze (40000, 60000) offen nein = none ∧
    zuschlagUntergrenze (40000, 60000) ja offen = none ∧ zuschlagUntergrenze (0, 20000) ja nein = some (0, 20000) := by
  decide

/-- § 114 für 2027: 73 €, 5 €, 13 €, 19 € nach BGBl. II Nr. 386/2026. -/
theorem asvg_saeumniszuschlag_2027 :
    saeumniszuschlag 2027 .anmeldungUeberSiebenTage false = some 7300 ∧ saeumniszuschlag 2027 (.beitragsgrundlageSpaet 5) false = some 500 ∧
    saeumniszuschlag 2027 (.beitragsgrundlageSpaet 6) false = some 1300 ∧ saeumniszuschlag 2027 (.beitragsgrundlageSpaet 10) false = some 1300 ∧
    saeumniszuschlag 2027 (.beitragsgrundlageSpaet 11) false = some 1900 ∧ saeumniszuschlag 2027 (.beitragsgrundlageSpaet 11) true = some 0 ∧
    saeumniszuschlag 2027 (.beitragsgrundlageSpaet 0) false = some 0 ∧
    saeumniszuschlag 2027 .beitragsgrundlageNachMonatsende false = some 7300 ∧ saeumniszuschlag 2027 .beitragsgrundlageNachMonatsende true = some 0 ∧
    saeumniszuschlag 2027 .fehlendeDatenNichtMitMeldung false = some 7300 ∧ saeumniszuschlag 2027 .abmeldungNichtRechtzeitig false = some 7300 ∧
    saeumniszuschlag 2027 .aenderungNichtRechtzeitig false = some 7300 ∧ saeumniszuschlag 2026 .anmeldungUeberSiebenTage false = some 7000 ∧
    saeumniszuschlag 2025 (.beitragsgrundlageSpaet 8) false = some 1100 ∧ saeumniszuschlag 2028 .anmeldungUeberSiebenTage false = none := by
  decide

theorem asvg_saeumniszuschlag_berichtigung_und_deckel :
    berichtigungsZuschlag 1249 true false = 1200 ∧ berichtigungsZuschlag 1250 true false = 1300 ∧
    berichtigungsZuschlag 1249 false false = 0 ∧ berichtigungsZuschlag 1249 true true = 5000 ∧
    deckel 100000 Beitragsgrundlage.hbgTag2027 = 100000 ∧ deckel 200000 Beitragsgrundlage.hbgTag2027 = 123500 ∧
    nachVerzicht 7300 2000 = 5300 ∧ nachVerzicht 7300 9999 = 0 ∧ guthabenGegenZinsen true = some false ∧
    guthabenGegenZinsen false = none ∧ fliesstAnEinheber true = some true ∧ fliesstAnEinheber false = none := by decide

/-- Kaufmännische Rundung an der Grenze (§§ 108a, 108f) und die Beträge 2025 und 2026 nach § 114 Abs 4. -/
theorem asvg_rundung_und_vorjahresbetraege :
    aufCent 12344 = 1234 ∧ festerBetrag 1 499 = 0 ∧ festerBetrag 1 500 = 1 ∧ aufwertungsfaktor 1 499 = 0 ∧ aufwertungsfaktor 1 500 = 1 ∧
    richtwert [5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] = some 1000 ∧ richtwert [6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] = some 1001 ∧
    betraege 2025 = some ⟨6500, 500, 1100, 1700⟩ ∧ betraege 2026 = some ⟨7000, 500, 1200, 1800⟩ := by decide

end AustrianLawLean.ASVG.Zuschlaege113
