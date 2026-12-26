import AustrianLawLean.KtnSHG.Anspruch
import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
/-!
# K-SHG 2021: Erbringung, Fristen des Verfahrens, Anzeige, Rückerstattung, Strafen, Übergang (§§ 16a, 21, 31, 33, 34, 41, 44)

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 16a
(`LKT40018056`), § 21 (`LKT40019900`; davor `LKT40015160` und `LKT40018064`), § 31 (`LKT40015170`), § 33 (`LKT40015172`), § 34
(`LKT40018070`; davor `LKT40015173`), § 41 (`LKT40015180`), § 44 (`LKT40015183`), Anlage 1 (`LKT40020465`).

Zitate (wörtlich, Auszüge):
* **§ 16a Abs 1 (Auszug):** „für höchstens drei Monate“
* **§ 21 Abs 2 Satz 3:** „Leistungen können höchstens sechs Monate ab Antragstellung oder Kenntnis der sozialen Notlage von Amts wegen
  (§ 27 Abs. 1) rückwirkend gewährt werden, wenn dies zur Vermeidung sozialer Härten erforderlich ist.“
* **§ 21 Abs 3:** „Die Auszahlung von Leistungen nach § 12 erfolgt ab einem errechneten Mindestbetrag von fünf Euro pro
  Haushaltsgemeinschaft monatlich.“
* **§ 21 Abs 5 Satz 1:** „Dauerleistungen können für längstens zwölf Monate gewährt werden, danach ist das weitere Vorliegen der
  Anspruchsvoraussetzungen neuerlich zu prüfen.“
* **§ 33 Abs 2:** „Die Frist für die Erhebung einer Beschwerde beträgt sechs Wochen.“
* **§ 34 Abs 2 (Auszug):** „binnen vier Wochen der Behörde oder dem zuständigen Träger von Privatrechten anzuzeigen.“
* **§ 34 Abs 3:** „Personen, die Leistungen nach diesem Gesetz wegen Verletzung der Anzeigepflicht nach Abs. 2 oder wegen bewusst
  unwahrer Angaben oder bewusster Verschweigung wesentlicher Tatsachen zu Unrecht in Anspruch genommen haben, haben diese
  rückzuerstatten oder dafür angemessenen Ersatz zu leisten.“
* **§ 34 Abs 5:** „Die Rückerstattung darf in angemessenen Teilbeträgen bewilligt werden, wenn sie auf andere Weise nicht möglich oder
  der rückerstattungspflichtigen Person nicht zumutbar ist. Die Rückerstattung darf gestundet oder ganz oder teilweise nachgesehen
  werden, wenn durch sie der Erfolg der Sozialhilfe gefährdet wäre, wenn sie zu besonderen Härten für die rückerstattungspflichtige
  Person führen würde oder wenn das Verfahren der Rückforderung mit einem Aufwand verbunden wäre, der in keinem Verhältnis zu der zu
  Unrecht in Anspruch genommenen Leistung steht.“
* **§ 41 Abs 3:** „Verwaltungsübertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 800 Euro
  oder mit einer Ersatzfreiheitsstrafe bis zu einer Woche zu ahnden.“
* **§ 44 Abs 7 Satz 1 (Auszug):** „gelten bis zum Ablauf des 31. Mai 2021 abweichend von § 6 Abs. 5 Z 5 als anspruchsberechtigte
  Personen im Sinne dieses Gesetzes.“

Die Verschiebung eines Fristendes auf den nächsten Werktag folgt § 33 Abs 2 AVG (Beschwerde, Verlangen eines Bescheids, Anzeige).

## Geltungsbeginn
Vor dem 1. Jänner 2021 `none`. Die Überbrückungshilfe (§ 16a) und die rückwirkende Gewährung (§ 21 Abs 2 Satz 3) gibt es seit 1. Mai
2023; bis dahin sagte § 21 Abs 2: „Der Kalendermonat ist einheitlich mit 30 Tagen anzunehmen.“ § 6 (`KtnSHG.Anspruch` bildet die geltende Fassung ab) wendet `anspruchAm`
in der Fassung des Stichtags an: Abs 5 Z 6 und 7 seit 1. Jänner 2025, Abs 7 seit 1. Mai 2023. Laufende Leistungen: § 44 Abs 3 (Minderung
erst ab 1. Juni 2021) und Art. IV Abs. 3 LGBl. Nr. 29/2023 (Minderung erst 16 Wochen nach Inkrafttreten).

## Rechtsprechung
Siehe `KtnSHG.Fassungen` (RIS-Abkürzung „SHG Krnt 2021“): KLVwG-1961/8/2022 zur Anzeige der Abwesenheit, KLVwG-1037/5/2021 zum
Übergang. Zur Rückerstattung nach § 34 Abs 3 und 5 haben wir keine Entscheidung gefunden.

## Befunde
* **Subsidiär Schutzberechtigte, die am 1. Jänner 2021 Mindestsicherung bezogen, blieben bis 31. Mai 2021 anspruchsberechtigt
  (`subsidiaer_uebergang`):** `KtnSHG.Anspruch.anspruch` bildet nur den Dauerzustand ab.
* **Seit 1. Mai 2023 sagt das Gesetz nicht mehr, mit wie vielen Tagen der Monat der Antragstellung zu rechnen ist
  (`antragsmonat_nur_stamm`).**

## Nicht modelliert
* Die Höhe der Rückerstattung und ihres Ersatzes, ihre Verjährung und andere Grundlagen einer Rückforderung; der Hinweis nach § 34
  Abs 7 hat im Modell keine Folge.
* § 21 Abs 6 bis 8 (Sachleistung und ihre Anrechnung); Abs 9 (Pfändung, Übertragung) steht in `KtnSHG.Antrag`.
* Der Lauf der Fristen bei Zustellmängeln; die Verfolgungsverjährung (§ 31 VStG) und das Verschulden (§ 5 VStG) bei § 41.
* § 31 Abs 3 (Auflagen); Abs 1, 4 und 5 (Mandatsbescheid, Schriftform) stehen in `KtnSHG.Antrag`.
* Der strafbare Versuch (§ 41 Abs 2); `uebertretung` behandelt nur die vollendete Tat.
* § 28 Abs 3: Kommt die Person ohne triftigen Grund ihrer Mitwirkungspflicht nicht nach, darf nach nachweislichem Hinweis auf die
  Folgen nach dem festgestellten Sachverhalt entschieden werden; Nachzahlungen finden nicht statt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 16a, 21, 31, 33, 34, 41, 44 K-SHG 2021 (Erbringung, Fristen, Rückerstattung, Strafen, Übergang) | `subsidiaer_uebergang`, `rueckerstattung_grenzen`, `beschwerde_wochenende`, `rueckwirkung_grenze`
namespace AustrianLawLean.KtnSHG.Verfahren
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnSHG.Fassungen AustrianLawLean.KtnSHG.Anspruch

/-- § 6 in der Fassung des Stichtags: Die Z 6 und 7 des Abs 5 gibt es erst seit 1. Jänner 2025 (LGBl. Nr. 82/2024), die
    Einzelfallausnahme des Abs 7 erst seit 1. Mai 2023 (LGBl. Nr. 29/2023; `LKT40015145`, `LKT40018058`). -/
def personFuer (f : Fassung) (p : Person) : Person :=
  { p with
    anderweitigVersorgt := p.anderweitigVersorgt && f == .novelle2025
    stationaer := p.stationaer && f == .novelle2025
    haerteAusnahme := if f = .stamm then nein else p.haerteAusnahme }

/-- § 6 am Stichtag samt § 44 Abs 7: Anspruch nach den persönlichen Voraussetzungen. `bezogMindestsicherung` = am 1. Jänner 2021 eine
    Leistung nach dem Kärntner Mindestsicherungsgesetz bezogen. Ausschlüsse und Ausnahme gelten in der Fassung des Stichtags
    (`personFuer`). `none` vor 2021. -/
def anspruchAm (stichtag : Datum) (p : Person) (bezogMindestsicherung : Bool) : Option Wertung :=
  (fassung stichtag).map (fun f =>
    let q := personFuer f p
    if q.status = .subsidiaer && bezogMindestsicherung && Datum.lt stichtag ⟨2021, 6, 1⟩ then
      ofBool (q.wohnsitzUndAufenthaltKtn && !ausgeschlossen q)
    else anspruch q)

/-- Bis 31. Mai 2021 ja, ab 1. Juni 2021 nein; ohne früheren Bezug nie. -/
theorem subsidiaer_uebergang :
    anspruchAm ⟨2021, 5, 31⟩ { musterStaatsbuerger with status := .subsidiaer } true = some ja ∧
    anspruchAm ⟨2021, 6, 1⟩ { musterStaatsbuerger with status := .subsidiaer } true = some nein ∧
    anspruchAm ⟨2021, 5, 31⟩ { musterStaatsbuerger with status := .subsidiaer } false = some nein := by decide

/-- Die Ausschlüsse der Z 6 und 7 wirken ab 1. Jänner 2025, die Härteausnahme ab 1. Mai 2023; je beide Seiten der Grenze. -/
theorem paragraph6_fassungen :
    anspruchAm ⟨2024, 12, 31⟩ { musterStaatsbuerger with stationaer := true } false = some ja ∧
    anspruchAm ⟨2025, 1, 1⟩ { musterStaatsbuerger with stationaer := true } false = some nein ∧
    anspruchAm ⟨2024, 12, 31⟩ { musterStaatsbuerger with anderweitigVersorgt := true } false = some ja ∧
    anspruchAm ⟨2025, 1, 1⟩ { musterStaatsbuerger with anderweitigVersorgt := true } false = some nein ∧
    anspruchAm ⟨2023, 4, 30⟩ { musterFremd 12 with haerteAusnahme := ja } false = some nein ∧
    anspruchAm ⟨2023, 5, 1⟩ { musterFremd 12 with haerteAusnahme := ja } false = some ja := by decide

/-- § 44 Abs 3 und Art. IV Abs. 3 LGBl. Nr. 29/2023: Ab wann wirkt die Neubemessung einer bei Inkrafttreten laufenden Dauerleistung,
    wenn sie zu einer Minderung oder Einstellung führt? -/
inductive Anlass where
  /-- Inkrafttreten des Gesetzes am 1. Jänner 2021. -/
  | gesetz2021
  /-- Inkrafttreten der Novelle LGBl. Nr. 29/2023 am 1. Mai 2023. -/
  | novelle2023
  deriving DecidableEq, Repr

/-- Der Tag, ab dem eine Minderung frühestens wirkt. -/
def minderungAb : Anlass → Datum
  | .gesetz2021 => ⟨2021, 6, 1⟩
  | .novelle2023 => Datum.plusTage ⟨2023, 5, 1⟩ (16 * 7)

theorem minderung_tage : minderungAb .gesetz2021 = ⟨2021, 6, 1⟩ ∧ minderungAb .novelle2023 = ⟨2023, 8, 21⟩ := by decide +kernel

/-- § 16a Abs 1: Überbrückungshilfe: Antrag nach § 27 eingebracht, die Umstände werden im Verfahren vor Abschluss der Ermittlungen bekannt
    (`vorAbschlussBekannt`) und erfordern sofortige Unterstützung, höchstens drei Monate.
    `none` vor dem 1. Mai 2023. -/
def ueberbrueckung (stichtag : Datum) (antragEingebracht vorAbschlussBekannt : Bool) (dringend : Wertung) (monate : Nat) : Option Wertung :=
  match fassung stichtag with
  | some .stamm | none => none
  | some _ => some (und (ofBool (antragEingebracht && vorAbschlussBekannt && decide (monate ≤ 3))) dringend)

theorem ueberbrueckung_grenze :
    ueberbrueckung ⟨2026, 1, 1⟩ true true ja 3 = some ja ∧ ueberbrueckung ⟨2026, 1, 1⟩ true true ja 4 = some nein ∧
    ueberbrueckung ⟨2026, 1, 1⟩ false true offen 1 = some nein ∧ ueberbrueckung ⟨2026, 1, 1⟩ true false ja 1 = some nein ∧
    ueberbrueckung ⟨2023, 4, 30⟩ true true ja 1 = none := by decide

/-- § 21 Abs 2 Satz 1 und 3 und § 4: Darf eine Leistung ab dem Tag `beginn` gewährt werden? `anknuepfung` = Antragstellung oder Kenntnis
    der sozialen Notlage von Amts wegen, `erstantrag` = erstmalige Antragstellung. Ab der Anknüpfung immer; früher seit 1. Mai 2023
    höchstens sechs Monate, wenn zur Vermeidung sozialer Härten erforderlich (Befugnis: `ja` heißt „darf“). Vor der erstmaligen
    Antragstellung beginnt der Bedarfszeitraum nach § 4 noch nicht; wie sich das zur Rückwirkung verhält, sagt das Gesetz nicht: `offen`,
    soweit nicht schon `nein` feststeht. Ebenso `offen` (**Lesart**: beides vertretbar) bei Anknüpfung seit 1. Mai 2023 für Zeiträume davor,
    weil es die Befugnis damals noch nicht gab und Art. IV LGBl. Nr. 29/2023 dazu nichts sagt. -/
def abWannZulaessig (anknuepfung erstantrag beginn : Datum) (haerte : Wertung) : Option Wertung :=
  match fassung anknuepfung with
  | none => none
  | some f =>
      let nach21 : Wertung :=
        if Datum.le anknuepfung beginn then ja
        else if f = .stamm then nein
        else
          let n := und (ofBool (Datum.le (DatumZurueck.monateZurueck anknuepfung 6) beginn)) haerte
          if Datum.lt beginn ⟨2023, 5, 1⟩ then und n offen else n
      some (if Datum.lt beginn erstantrag then und nach21 offen else nach21)

theorem rueckwirkung_grenze :
    abWannZulaessig ⟨2026, 9, 15⟩ ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ ja = some ja ∧
    abWannZulaessig ⟨2026, 9, 15⟩ ⟨2025, 1, 1⟩ ⟨2026, 3, 14⟩ ja = some nein ∧
    abWannZulaessig ⟨2026, 9, 15⟩ ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ offen = some offen ∧
    abWannZulaessig ⟨2023, 4, 30⟩ ⟨2022, 1, 1⟩ ⟨2023, 4, 29⟩ ja = some nein ∧
    abWannZulaessig ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ nein = some ja ∧
    abWannZulaessig ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 14⟩ ja = some offen ∧
    abWannZulaessig ⟨2023, 7, 1⟩ ⟨2022, 1, 1⟩ ⟨2023, 4, 30⟩ ja = some offen ∧
    abWannZulaessig ⟨2023, 7, 1⟩ ⟨2022, 1, 1⟩ ⟨2023, 5, 1⟩ ja = some ja := by decide

/-- § 21 Abs 2 in der Stammfassung: Tage des Antragsmonats bei einem Monat zu 30 Tagen, ab dem Tag der Antragstellung. `none` ab 1. Mai
    2023 (kein Teiler genannt) und für den 31. (die Stammfassung sagt nicht, was mit ihm ist). -/
def antragsmonatTage (antrag : Datum) : Option Nat :=
  if fassung antrag = some .stamm && decide (antrag.tag ≤ 30) then some (31 - antrag.tag) else none

theorem antragsmonat_nur_stamm :
    antragsmonatTage ⟨2022, 3, 1⟩ = some 30 ∧ antragsmonatTage ⟨2022, 3, 30⟩ = some 1 ∧ antragsmonatTage ⟨2022, 3, 31⟩ = none ∧
    antragsmonatTage ⟨2023, 5, 1⟩ = none := by decide

/-- § 21 Abs 3: Wird der errechnete Betrag (Cent je Haushaltsgemeinschaft und Monat) ausgezahlt? -/
def wirdAusbezahlt (stichtag : Datum) (betragCent : Nat) : Option Bool :=
  (fassung stichtag).map (fun _ => decide (500 ≤ betragCent))

theorem mindestbetrag_grenze :
    wirdAusbezahlt ⟨2026, 1, 1⟩ 499 = some false ∧ wirdAusbezahlt ⟨2026, 1, 1⟩ 500 = some true := by decide

/-- § 21 Abs 4 Satz 2: Dauerleistung bei voraussichtlichem Bedarf für mehr als drei Monate. -/
def dauerleistung (stichtag : Datum) (bedarfMonate : Nat) : Option Bool :=
  (fassung stichtag).map (fun _ => decide (3 < bedarfMonate))

/-- § 21 Abs 5: Darf eine Dauerleistung für `monate` zuerkannt werden? Längstens zwölf, außer für Personen nach § 10 Abs 5. -/
def zuerkennungsdauer (stichtag : Datum) (monate : Nat) (person10Abs5 : Bool) : Option Bool :=
  (fassung stichtag).map (fun _ => person10Abs5 || decide (monate ≤ 12))

theorem ktn_dauer_grenzen :
    dauerleistung ⟨2026, 1, 1⟩ 3 = some false ∧ dauerleistung ⟨2026, 1, 1⟩ 4 = some true ∧
    zuerkennungsdauer ⟨2026, 1, 1⟩ 12 false = some true ∧ zuerkennungsdauer ⟨2026, 1, 1⟩ 13 false = some false ∧
    zuerkennungsdauer ⟨2026, 1, 1⟩ 36 true = some true := by decide

/-- § 33 Abs 2: letzter Tag der Beschwerdefrist: sechs Wochen ab Zustellung, an einem freien Tag der nächste Werktag (§ 33 Abs 2 AVG).
    `none` bei Zustellung vor 2021. -/
def beschwerdeEnde (zustellung : Datum) : Option Datum :=
  (fassung zustellung).map (fun _ => fristendeAvg33 (zustellung.plusTage 42))

/-- Zustellung am 14. Februar 2026 (Samstag): Sechs Wochen später ist wieder Samstag, der 28. März; Ende Montag, 30. März. Zustellung am
    16. Februar: Ende am 30. März selbst. -/
theorem beschwerde_wochenende :
    beschwerdeEnde ⟨2026, 2, 14⟩ = some ⟨2026, 3, 30⟩ ∧ beschwerdeEnde ⟨2026, 2, 16⟩ = some ⟨2026, 3, 30⟩ := by decide +kernel

/-- § 31 Abs 5: letzter Tag, um nach einer Mitteilung über die Neubemessung einen schriftlichen Bescheid zu verlangen (zwei Monate,
    § 33 Abs 2 AVG). -/
def bescheidVerlangenBis (mitteilung : Datum) : Option Datum :=
  (fassung mitteilung).map (fun _ => fristendeAvg33 (mitteilung.plusMonate 2))

theorem verlangen_frist : bescheidVerlangenBis ⟨2026, 1, 15⟩ = some ⟨2026, 3, 16⟩ := by decide +kernel

/-- § 31 Abs 2: Entscheidet die Behörde über Leistungen nach §§ 12 und 16 Abs 1 oder 2 rechtzeitig (binnen drei Monaten ab Einlangen)? Ob
    sich das Ende an einem freien Tag verschiebt, ist bei einer Höchstfrist der Behörde offen (**Lesart**: beide Enden). -/
def entscheidungRechtzeitig (einlangen entscheidung : Datum) : Option Wertung :=
  (fassung einlangen).map (fun _ => rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 3) entscheidung)

/-- 14. März 2026 ist ein Samstag: am Montag offen, am Dienstag zu spät. -/
theorem ktn_entscheidungsfrist :
    entscheidungRechtzeitig ⟨2025, 12, 14⟩ ⟨2026, 3, 14⟩ = some ja ∧ entscheidungRechtzeitig ⟨2025, 12, 14⟩ ⟨2026, 3, 16⟩ = some offen ∧
    entscheidungRechtzeitig ⟨2025, 12, 14⟩ ⟨2026, 3, 17⟩ = some nein := by decide +kernel

/-- § 34 Abs 2: Sind Abwesenheiten anzuzeigen? Aufenthalte in Kranken- oder Kuranstalten immer (**Lesart:** die Zweiwochengrenze
    bezieht sich nur auf die sonstigen Abwesenheiten), sonstige nur, wenn sie länger als zwei Wochen dauern. -/
def abwesenheitAnzeigepflichtig (stichtag : Datum) (krankenanstalt : Bool) (tage : Nat) : Option Bool :=
  (fassung stichtag).map (fun _ => krankenanstalt || decide (14 < tage))

theorem abwesenheit_grenze :
    abwesenheitAnzeigepflichtig ⟨2026, 1, 1⟩ false 14 = some false ∧ abwesenheitAnzeigepflichtig ⟨2026, 1, 1⟩ false 15 = some true ∧
    abwesenheitAnzeigepflichtig ⟨2026, 1, 1⟩ true 1 = some true := by decide

/-- § 34 Abs 2: letzter Tag der Anzeige: vier Wochen ab dem Tag, an dem die Änderung eingetreten und bekannt ist (**Lesart**),
    § 33 Abs 2 AVG. -/
def anzeigeBis (bekannt : Datum) : Option Datum :=
  (fassung bekannt).map (fun _ => fristendeAvg33 (bekannt.plusTage 28))

theorem ktn_anzeige_frist : anzeigeBis ⟨2026, 3, 2⟩ = some ⟨2026, 3, 30⟩ := by decide +kernel

/-- Tatsachen zur Rückerstattung nach § 34 Abs 3. -/
structure Rueckforderung where
  /-- Wurde eine Leistung zu Unrecht in Anspruch genommen? -/
  zuUnrecht : Bool
  /-- Geschah das wegen eines der folgenden Gründe („wegen“)? -/
  ursaechlich : Bool
  /-- Anzeigepflicht nach Abs 2 verletzt. -/
  anzeigeVerletzt : Bool
  /-- Bewusst unwahre Angaben. -/
  bewusstUnwahr : Bool
  /-- Eine Tatsache bewusst verschwiegen. -/
  bewusstVerschwiegen : Bool
  /-- Ist die verschwiegene Tatsache wesentlich? -/
  wesentlich : Wertung

/-- § 34 Abs 3: Muss rückerstattet (oder angemessener Ersatz geleistet) werden? `nein` heißt nur: nicht nach § 34 Abs 3. `none` vor
    2021. -/
def rueckerstattungPflicht (stichtag : Datum) (r : Rueckforderung) : Option Wertung :=
  (fassung stichtag).map (fun _ =>
    und (ofBool (r.zuUnrecht && r.ursaechlich))
      (oder (ofBool (r.anzeigeVerletzt || r.bewusstUnwahr)) (und (ofBool r.bewusstVerschwiegen) r.wesentlich)))

/-- § 34 Abs 5 Satz 1: Darf die Behörde die Rückerstattung in Teilbeträgen bewilligen? Nur bei bestehender Pflicht. -/
def ratenZulaessig (stichtag : Datum) (r : Rueckforderung) (andersNichtMoeglich nichtZumutbar : Wertung) : Option Wertung :=
  (rueckerstattungPflicht stichtag r).map (fun p => und p (oder andersNichtMoeglich nichtZumutbar))

/-- § 34 Abs 5 Satz 2: Darf die Behörde stunden oder ganz oder teilweise nachsehen? Nur bei bestehender Pflicht; jeder der drei Gründe
    reicht. -/
def stundungNachsichtZulaessig (stichtag : Datum) (r : Rueckforderung)
    (erfolgGefaehrdet besondereHaerte aufwandUnverhaeltnismaessig : Wertung) : Option Wertung :=
  (rueckerstattungPflicht stichtag r).map (fun p =>
    und p (oder erfolgGefaehrdet (oder besondereHaerte aufwandUnverhaeltnismaessig)))

/-- Muster: zu viel bezogen, weil die Anzeige unterblieb. -/
def musterAnzeige : Rueckforderung :=
  { zuUnrecht := true, ursaechlich := true, anzeigeVerletzt := true, bewusstUnwahr := false, bewusstVerschwiegen := false,
    wesentlich := nein }

/-- Ohne Unrecht oder ohne den Zusammenhang keine Pflicht; jeder der drei Gründe genügt, das Verschweigen nur bei wesentlichen
    Tatsachen; Raten und Nachsicht brauchen Pflicht und Grund. -/
theorem rueckerstattung_grenzen :
    rueckerstattungPflicht ⟨2026, 1, 1⟩ musterAnzeige = some ja ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩ { musterAnzeige with zuUnrecht := false } = some nein ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩ { musterAnzeige with ursaechlich := false } = some nein ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩ { musterAnzeige with anzeigeVerletzt := false } = some nein ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩ { musterAnzeige with anzeigeVerletzt := false, bewusstUnwahr := true } = some ja ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩
      { musterAnzeige with anzeigeVerletzt := false, bewusstVerschwiegen := true, wesentlich := ja } = some ja ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩
      { musterAnzeige with anzeigeVerletzt := false, bewusstVerschwiegen := true, wesentlich := offen } = some offen ∧
    rueckerstattungPflicht ⟨2026, 1, 1⟩
      { musterAnzeige with anzeigeVerletzt := false, bewusstVerschwiegen := true } = some nein ∧
    ratenZulaessig ⟨2026, 1, 1⟩ musterAnzeige ja nein = some ja ∧ ratenZulaessig ⟨2026, 1, 1⟩ musterAnzeige nein ja = some ja ∧
    ratenZulaessig ⟨2026, 1, 1⟩ musterAnzeige nein nein = some nein ∧
    ratenZulaessig ⟨2026, 1, 1⟩ { musterAnzeige with zuUnrecht := false } ja ja = some nein ∧
    stundungNachsichtZulaessig ⟨2026, 1, 1⟩ musterAnzeige ja nein nein = some ja ∧
    stundungNachsichtZulaessig ⟨2026, 1, 1⟩ musterAnzeige nein ja nein = some ja ∧
    stundungNachsichtZulaessig ⟨2026, 1, 1⟩ musterAnzeige nein nein ja = some ja ∧
    stundungNachsichtZulaessig ⟨2026, 1, 1⟩ musterAnzeige nein nein nein = some nein ∧
    stundungNachsichtZulaessig ⟨2026, 1, 1⟩ { musterAnzeige with anzeigeVerletzt := false } ja ja ja = some nein ∧
    rueckerstattungPflicht ⟨2020, 12, 31⟩ musterAnzeige = none := by decide

/-- § 41 Abs 1: die vollendeten Taten. -/
inductive Tat where
  /-- Anzeigepflicht nach § 34 oder Auskunftspflicht nach § 29 Abs 3 nicht oder nicht rechtzeitig erfüllt (Z 1). -/
  | pflichtVerletzt
  /-- Leistungen durch unwahre Angaben oder Verschweigen in Anspruch genommen (Z 2); strafbar nur vorsätzlich. -/
  | erschlichen (vorsaetzlich : Bool)
  deriving DecidableEq, Repr

/-- § 41 Abs 1: Liegt eine Verwaltungsübertretung vor? -/
def uebertretung (tatzeit : Datum) (t : Tat) : Option Bool :=
  (fassung tatzeit).map (fun _ => match t with
    | .pflichtVerletzt => true
    | .erschlichen v => v)

/-- § 41 Abs 3: Höchstmaß der Geldstrafe in Cent und der Ersatzfreiheitsstrafe in Tagen. -/
def strafrahmen (tatzeit : Datum) : Option (Nat × Nat) := (fassung tatzeit).map (fun _ => (80000, 7))

theorem ktn_strafe :
    uebertretung ⟨2026, 1, 1⟩ (.erschlichen false) = some false ∧ uebertretung ⟨2026, 1, 1⟩ (.erschlichen true) = some true ∧
    uebertretung ⟨2026, 1, 1⟩ .pflichtVerletzt = some true ∧ strafrahmen ⟨2026, 1, 1⟩ = some (80000, 7) ∧
    strafrahmen ⟨2020, 12, 31⟩ = none := by decide

end AustrianLawLean.KtnSHG.Verfahren
