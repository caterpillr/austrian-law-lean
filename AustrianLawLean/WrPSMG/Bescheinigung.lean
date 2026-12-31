import AustrianLawLean.StmkPSMG.Bescheinigung
import AustrianLawLean.WrPSMG.Strafen
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Wiener Pflanzenschutzmittelgesetz: Ausbildung und Ausbildungsbescheinigung (§ 4 Abs 3 und 4, §§ 9b, 9c, 9e)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer `20000418`), geltende Fassung am
31. Dezember 2026. Dokumentnummern: § 4 (`LWI40017156`, seit 14. Dezember 2024), § 9b (`LWI40007423`), § 9c (`LWI40007424`)
(beide seit 1. Jänner 2014), § 9e (`LWI40017162`, seit 14. Dezember 2024; frühere Fassung `LWI40010730`, 12. August 2015 bis
13. Dezember 2024).

Zitate (wörtlich, geltende Fassung):
* **§ 4 Abs 4:** „Sollte eine der Wiener Ausbildungsbescheinigung gleichwertige Ausbildungsbescheinigung ohne Lichtbild sein, so ist
  die berufliche Verwenderin bzw. der berufliche Verwender verpflichtet bei der Verwendung von Pflanzenschutzmitteln neben der
  Ausbildungsbescheinigung auch einen gültigen amtlichen Lichtbildausweis (Führerschein, Personalausweis, etc…) mit sich zu führen“
* **§ 9b Abs 1 lit a:** „eine im Inland absolvierte landwirtschaftliche Fachschule,“
* **§ 9c Abs 2:** „Der erfolgreiche Abschluss eines Fortbildungskurses an einer von den übrigen Bundesländern akkreditierten
  Ausbildungs- bzw. Fortbildungsstelle, sofern der Kursinhalt die im Abs. 1 genannten Voraussetzungen erfüllt und dieser
  Kursinhalt der Behörde nachgewiesen wird, gilt den Wiener Fortbildungskursen jedenfalls als gleichwertig.“
* **§ 9e Abs 2 lit b:** „über eine Ausbildung im Sinne der §§ 9b bzw. 9c verfügt und der erfolgreiche Abschluss dieser Ausbildung bzw.
  Fortbildung nicht länger als sechs Jahre zurückliegt, gerechnet vom Tag des Einlangens des Ausstellungsansuchens einer
  Ausbildungsbescheinigung bei der zuständigen Behörde.“ „Sofern der erfolgreiche Abschluss der entsprechenden Aus- bzw.
  Fortbildung mehr als sechs Jahre zurück liegt, darf die Behörde eine entsprechende Bestätigung nur ausstellen, wenn die
  beantragende Person nachweist, dass sie seit Abschluss der Aus- bzw. Fortbildung durchgehend einschlägig fachlich tätig war.“
* **§ 9e Abs 3:** „Die Verlässlichkeit ist nicht gegeben bei Personen, die in den letzten fünf Jahren“ „a) von einem Gericht wegen
  eines Verbrechens oder eines Vergehens, das unter Gebrauch von Pflanzenschutzmitteln, Chemikalien, Pestiziden oder sonstigen
  giftigen Stoffen verübt wurde, verurteilt worden sind, oder“ „b) mehr als einmal wegen Übertretungen dieses Gesetzes oder von
  sonstigen pflanzenschutzmittel- oder chemikalienrechtlichen Vorschriften bestraft wurden.“
* **§ 9e Abs 5:** „Die erstmalige Ausbildungsbescheinigung (Abs. 1) ist auf sechs Jahre zu befristen.“ „Die Behörde hat über Antrag
  die Ausbildungsbescheinigung um jeweils weitere sechs Jahre zu verlängern, wenn die erfolgreiche Teilnahme eines
  Weiterbildungskurses nachgewiesen wird, wobei der nachgewiesene Weiterbildungskurs innerhalb der letzten zwei Jahre vor Ablauf
  der sechsjährigen Gültigkeitsdauer der Ausbildungsbescheinigung absolviert worden sein muss, sowie die Verlässlichkeit
  (Abs. 3) weiterhin gegeben ist.“
* **§ 9e Abs 8:** „Zeitlich und sachlich gültige Ausbildungsbescheinigungen anderer österreichischen Bundesländer, welche für
  berufliche Verwender, nach den im jeweiligen Bundesland im Zeitpunkt der Erlassung des § 9e Abs. 8 des gegenständlichen Gesetzes,
  in Ausführung des Art. 5 der Richtlinie 2009/128/EG geltenden landesrechtlichen Bestimmungen ausgegeben wurden, gelten den Wiener
  Ausbildungsbescheinigungen als gleichwertig“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 9e Abs 5 gilt in der heutigen Fassung seit 14. Dezember 2024. Vom 12. August 2015 bis 13. Dezember 2024 nannte Abs 5 für die
Verlängerung nur den Weiterbildungskurs, nicht die Verlässlichkeit; `Verlaengerung.ergebnis` rechnet nach dem Tag des Antrags.
Damals wie heute war nach Abs 7 zu entziehen, wenn die Voraussetzungen der Erteilung nicht mehr gegeben waren; für eine alte
Verlängerung ohne Verlässlichkeit ist das Ergebnis darum `offen`.
Für Anträge vor dem 12. August 2015 gibt es `none`. Der Erstantrag (Abs 2) wird ab 14. Dezember 2024 beantwortet, davor `none`.

Frühjahr 2020: Die Zeiträume von zwei, fünf und sechs Jahren sind Zeiträume des materiellen Rechts, an denen keine Frist einer
Handlung läuft; die COVID-19-Gesetze sind auf sie nicht angewandt (Antragstage dieses Moduls liegen ab 2015).

## Rechtsprechung

Abgefragt im RIS (Titel „Wiener Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026; Suchworte zu Aufzeichnungen, Bescheinigung und Beschlagnahme bei Lvwg und Vwgh,
31. 12. 2026): keine Entscheidung mit diesem
Gesetz als Fundstelle. Die Lesarten unten sind durch keine Entscheidung belegt.

## Lesarten

* **„in den letzten fünf Jahren“ (§ 9e Abs 3):** vom Tag der Beurteilung zurück, wie in der Steiermark
  (`StmkPSMG.Bescheinigung.verlaesslich`, hier mitverwendet); der fünfte Jahrestag ist `offen`.
* **Sechs Jahre (§ 9e Abs 2 lit b):** vom Antragstag zurückgerechnet, ohne Verschiebung (bloßer Zeitablauf; Gegenlesart: der
  vorangehende Werktag des zurückgerechneten Tages). Der sechste Jahrestag ist noch „nicht länger“.
* **„innerhalb der letzten zwei Jahre vor Ablauf“:** Der Kurs genau zwei Jahre vor dem Ablauftag ist `offen`, ebenso ein Kurs
  zwischen Antrag und Ablauf.
* **29. Februar:** Beim Zurückrechnen wird er auf den 28. Februar gesetzt; bei einem Antrag am 29. Februar gilt ein Abschluss am
  28. Februar sechs Jahre davor noch als nicht älter.
* **Anderes Bundesland (§ 9e Abs 8):** Maßgeblich ist das Landesrecht bei Erlassung des Abs 8 (statischer Bezug nach dem
  Wortlaut); ob eine Bescheinigung danach ausgegeben ist, ist eine Eingabe.

## Befunde

* **Seit Dezember 2024 zählt beim Verlängern auch die Verlässlichkeit (`verlaengerung_alt_ohne_verlaesslichkeit`):** Zwei
  Verwaltungsstrafen stehen einem Antrag ab 14. Dezember 2024 entgegen; für einen Antrag davor ist das wegen Abs 7 `offen`.
* **Ohne Kurs keine Verlängerung (`wien_verlaengerung_ohne_kurs_nein`).**

## Nicht modelliert

* **§ 9b Abs 2 und 3:** die Anerkennung anderer Nachweise im Einzelnen; ein anerkannter Nachweis ist Eingabe.
* **§ 9d:** Veranstaltung und Inhalt der Weiterbildungskurse; ein absolvierter Kurs ist Eingabe.
* **§ 9e Abs 1, 4 und 6:** Antrag, Beilagen und Schriftform.
* **§ 9e Abs 9:** die Voraussetzungen der Untersagung bei Bescheinigungen anderer Länder; die Untersagung ist Eingabe.
* **§ 9f:** Inhalt der Bescheinigung.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p9e/abs1: Antrag (Verfahren).
* @nicht-modelliert p9e/abs4: Beilagen zum Antrag.
* @nicht-modelliert p9e/abs6: Schriftform beim weiteren Verlängern.
* @nicht-modelliert p9e/abs9: Untersagung im Einzelnen; `ersetztWiener` nimmt sie als Eingabe.
* @nicht-modelliert p9b/abs2: Anerkennung anderer Ausbildungen mit Bescheid (Verfahren); der anerkannte Nachweis ist Eingabe (`Nachweis.anerkannt`).
* @nicht-modelliert p9b/abs3: Verordnungsermächtigung zur Gleichwertigkeit.
* @nicht-modelliert p9c/abs3: Verweis auf § 9b Abs 2 und 3 (dieselbe Anerkennung für Fortbildungen; Verfahren).
-/

-- Modultabelle: § 4 Abs 3 und 4, §§ 9b, 9c, 9e Wr. PflSchMG (Ausbildung, Ausbildungsbescheinigung: Antrag, sechs Jahre, Verlängerung, Mitführen) | `verlaengerung_alt_ohne_verlaesslichkeit`, `wien_verlaengerung_ohne_kurs_nein`

namespace AustrianLawLean.WrPSMG.Bescheinigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StmkPSMG.Bescheinigung (Vorgeschichte verlaesslich)

/-- Beginn der geltenden Fassung des § 9e (14. Dezember 2024). -/
def geltungsbeginn : Datum := ⟨2024, 12, 14⟩

/-- Beginn der Fassung davor, die hier für die Verlängerung mitgeführt wird (12. August 2015). -/
def fruehereFassungAb : Datum := ⟨2015, 8, 12⟩

/-! ## Die Ausbildung (§ 9b Abs 1, § 9c) -/

/-- Die Nachweise einer Ausbildung oder Fortbildung. -/
inductive Nachweis where
  /-- § 9b Abs 1 lit a: landwirtschaftliche Fachschule. -/
  | fachschule (imInland : Bool)
  /-- § 9b Abs 1 lit b: landwirtschaftliche oder einschlägige gewerbliche Berufsausbildung. -/
  | berufsausbildung
  /-- § 9b Abs 1 lit c: höhere land- und forstwirtschaftliche oder einschlägige höhere technische Lehranstalt. -/
  | hoehereLehranstalt
  /-- § 9b Abs 1 lit d: Universitätsstudium einschlägiger Fachrichtung. -/
  | universitaet
  /-- § 9b Abs 1 lit e: Gewerbeberechtigung für die Schädlingsbekämpfung. -/
  | gewerbeSchaedlingsbekaempfung
  /-- § 9b Abs 2: mit Bescheid anerkannter Nachweis. -/
  | anerkannt
  /-- § 9c Abs 1: Fortbildungskurs der Behörde oder einer beauftragten Stelle. -/
  | fortbildungWien
  /-- § 9c Abs 2: Kurs einer in einem anderen Bundesland akkreditierten Stelle. -/
  | fortbildungAnderesLand (inhaltNachgewiesen : Bool)
  deriving DecidableEq, Repr

/-- Zählt der Nachweis als Ausbildung? Eine Fachschule im Ausland braucht die Anerkennung (`anerkannt`), ein Kurs eines anderen
    Landes den Nachweis des Inhalts.

@key p9b/abs1
@key p9c/abs1
@key p9c/abs2 -/
def Nachweis.zaehlt : Nachweis → Bool
  | .fachschule imInland => imInland
  | .fortbildungAnderesLand inhaltNachgewiesen => inhaltNachgewiesen
  | _ => true

/-! ## Die erstmalige Ausstellung (§ 9e Abs 2 und 3) -/

/-- ‚nicht länger als `jahre` Jahre zurück‘: Liegt das Ereignis nicht vor dem Tag `jahre` Jahre vor dem Antrag (zurückgerechnet,
    ohne Verschiebung; Lesart im Kopf)? Ein Ereignis nach dem Antrag zählt nicht. -/
def nichtAelterAls (ereignis : Datum) (jahre : Nat) (antrag : Datum) : Wertung :=
  if Datum.lt antrag ereignis then .nein
  else ofBool (Datum.le (DatumZurueck.monateZurueck antrag (12 * jahre)) ereignis)

/-- Die Tatsachen eines Antrags auf erstmalige Ausstellung. -/
structure Erstantrag where
  /-- Tatsache: Tag des Einlangens bei der Behörde. -/
  antragstag : Datum
  nachweis : Nachweis
  /-- Tatsache: Tag des erfolgreichen Abschlusses (bei der Gewerbeberechtigung: der Tag, den die Behörde dafür ansetzt). -/
  abschluss : Datum
  vorgeschichte : Vorgeschichte
  /-- Wertung der Behörde: seit dem Abschluss durchgehend einschlägig fachlich tätig. Nur bei älterer Ausbildung erheblich. -/
  durchgehendTaetig : Wertung := .offen

/-- Die Ausbildung als Voraussetzung: Bis sechs Jahre nach dem Abschluss genügt sie; danach darf die Behörde nur bei durchgehender
    Tätigkeit ausstellen (dann `offen`). -/
def ausbildungGenuegt (a : Erstantrag) : Wertung :=
  if a.nachweis.zaehlt = false then .nein
  else match nichtAelterAls a.abschluss 6 a.antragstag with
    | .ja => .ja
    | alter =>
      if Datum.lt a.antragstag a.abschluss then .nein
      else oder alter (und a.durchgehendTaetig .offen)

/-- Ob dem Antrag stattzugeben ist (§ 9e Abs 2): verlässlich und ausgebildet. `none` vor dem 14. Dezember 2024.

@key p9e/abs2
@key p9e/abs3 -/
def Erstantrag.stattgeben (a : Erstantrag) : Option Wertung :=
  if Datum.lt a.antragstag geltungsbeginn then none
  else some (und (verlaesslich a.vorgeschichte a.antragstag) (ausbildungGenuegt a))

/-! ## Die Verlängerung (§ 9e Abs 5) -/

/-- Der Kurs liegt „innerhalb der letzten zwei Jahre vor Ablauf“. -/
def kursImFenster (kurs ablauf : Datum) : Wertung :=
  if Datum.lt ablauf kurs then .nein
  else if Datum.lt ablauf (kurs.plusJahre 2) then .ja
  else if ablauf = kurs.plusJahre 2 then .offen
  else .nein

/-- Die Tatsachen eines Antrags auf Verlängerung. -/
structure Verlaengerung where
  antragstag : Datum
  /-- Tatsache: letzter Tag der Gültigkeit nach der Bescheinigung. -/
  ablauf : Datum
  /-- Tatsache: Tag des erfolgreich absolvierten Weiterbildungskurses, sonst `none`. -/
  kurs : Option Datum
  vorgeschichte : Vorgeschichte

/-- Der Kurs als Voraussetzung. Abs 5 verlangt nicht ausdrücklich, dass er vor dem Antrag liegt; ein Kurs danach, aber im
    Zeitfenster, kann im Verfahren nachgewiesen werden oder nicht (`offen`). -/
def Verlaengerung.kursErfuellt (v : Verlaengerung) : Wertung :=
  match v.kurs with
  | none => .nein
  | some k => if Datum.lt v.antragstag k then und (kursImFenster k v.ablauf) .offen else kursImFenster k v.ablauf

/-- Ob die Behörde zu verlängern hat. Ab 14. Dezember 2024: Kurs und Verlässlichkeit; davor (ab 12. August 2015) nennt Abs 5 nur
    den Kurs, ohne Verlässlichkeit bleibt es wegen Abs 7 `offen`. Ein Antrag nach Ablauf ist `offen`, weil Abs 5 keine Frist nennt.

@key p9e/abs5 -/
def Verlaengerung.ergebnis (v : Verlaengerung) : Option Wertung :=
  if Datum.lt v.antragstag fruehereFassungAb then none
  else
    let rechtzeitig : Wertung := if Datum.le v.antragstag v.ablauf then .ja else .offen
    let person : Wertung :=
      if Datum.lt v.antragstag geltungsbeginn then
        (match verlaesslich v.vorgeschichte v.antragstag with
          | .ja => .ja
          | _ => .offen)
      else verlaesslich v.vorgeschichte v.antragstag
    some (und rechtzeitig (und v.kursErfuellt person))

/-- Ob die Bescheinigung zu entziehen ist, weil die Verlässlichkeit fehlt.

@key p9e/abs7 -/
def entziehung (v : Vorgeschichte) (stichtag : Datum) : Wertung := nicht (verlaesslich v stichtag)

/-! ## Bescheinigungen anderer Länder und Mitführen (§ 4 Abs 3 und 4, § 9e Abs 8) -/

/-- Ob eine Bescheinigung eines anderen österreichischen Bundeslandes die Wiener ersetzt: gültig, nicht vom Magistrat untersagt
    und nach dem Landesrecht ausgegeben, das bei Erlassung des § 9e Abs 8 galt (`nachDamaligemRecht`). Ausländische
    Bescheinigungen nennt Abs 8 nicht.

@key p9e/abs8 -/
def ersetztWiener (anderesBundesland gueltig untersagt : Bool) (nachDamaligemRecht : Wertung) : Wertung :=
  und (ofBool (anderesBundesland && gueltig && !untersagt)) nachDamaligemRecht

/-- Was beim Verwenden mitgeführt wird. -/
structure Mitfuehren where
  /-- Tatsache: die Bescheinigung ist eine gleichwertige ohne Lichtbild. -/
  gleichwertigOhneLichtbild : Bool
  /-- Tatsache: Bescheinigung mitgeführt und auf Verlangen vorgewiesen. -/
  bescheinigungDabei : Bool
  /-- Tatsache: gültiger amtlicher Lichtbildausweis mitgeführt und vorgewiesen. -/
  ausweisDabei : Bool

/-- Die verletzten Pflichten, als Tatbestände der Strafbestimmung (zum offenen Verweis siehe `WrPSMG.Strafen.verweisTrifft`).

@key p4/abs3
@key p4/abs4 -/
def Mitfuehren.verstoesse (m : Mitfuehren) : List Strafen.Tatbestand :=
  (if m.bescheinigungDabei then [] else [.bescheinigung1000]) ++
  (if m.gleichwertigOhneLichtbild && !m.ausweisDabei then [.lichtbild1000] else [])

/-! ## Sätze und Beispiele -/

/-- Ohne Weiterbildungskurs wird nicht verlängert. -/
theorem wien_verlaengerung_ohne_kurs_nein (v : Verlaengerung) (h : v.kurs = none)
    (ha : Datum.lt v.antragstag fruehereFassungAb = false) : v.ergebnis = some .nein := by
  unfold Verlaengerung.ergebnis Verlaengerung.kursErfuellt
  simp only [ha, h]
  cases (if Datum.le v.antragstag v.ablauf then Wertung.ja else .offen) <;>
    cases (Datum.lt v.antragstag geltungsbeginn) <;> cases verlaesslich v.vorgeschichte v.antragstag <;> rfl

/-- Wer eine Wiener Bescheinigung mit sich führt, begeht keinen der beiden Verstöße, auch ohne Ausweis. -/
theorem wiener_bescheinigung_genuegt (ausweis : Bool) : (⟨false, true, ausweis⟩ : Mitfuehren).verstoesse = [] := by
  cases ausweis <;> rfl

/-- Muster: Verlängerung einer Bescheinigung, die am 30. Juni 2027 abläuft, mit Kurs vom März 2026, beantragt im Mai 2027. -/
def musterVerlaengerung : Verlaengerung := ⟨⟨2027, 5, 3⟩, ⟨2027, 6, 30⟩, some ⟨2026, 3, 10⟩, ⟨[], []⟩⟩

example : musterVerlaengerung.ergebnis = some .ja := by decide +kernel

example : ({ musterVerlaengerung with kurs := none } : Verlaengerung).ergebnis = some .nein :=
  wien_verlaengerung_ohne_kurs_nein _ rfl (by decide)

/-- Kurs am 30. Juni 2025: genau zwei Jahre vor Ablauf, `offen`; einen Tag früher `nein`; einen Tag später `ja`. -/
example : ({ musterVerlaengerung with kurs := some ⟨2025, 6, 30⟩ } : Verlaengerung).ergebnis = some .offen ∧
    ({ musterVerlaengerung with kurs := some ⟨2025, 6, 29⟩ } : Verlaengerung).ergebnis = some .nein ∧
    ({ musterVerlaengerung with kurs := some ⟨2025, 7, 1⟩ } : Verlaengerung).ergebnis = some .ja := by decide +kernel

/-- Am Ablauftag `ja`, am Tag danach `offen`. -/
example : ({ musterVerlaengerung with antragstag := ⟨2027, 6, 30⟩ } : Verlaengerung).ergebnis = some .ja ∧
    ({ musterVerlaengerung with antragstag := ⟨2027, 7, 1⟩ } : Verlaengerung).ergebnis = some .offen := by decide +kernel

/-- Ein Kurs nach dem Antragstag, aber vor dem Ablauf: `offen`; nach dem Ablauf: `nein`. -/
example : ({ musterVerlaengerung with kurs := some ⟨2027, 6, 1⟩ } : Verlaengerung).ergebnis = some .offen ∧
    ({ musterVerlaengerung with kurs := some ⟨2027, 7, 1⟩ } : Verlaengerung).ergebnis = some .nein := by decide +kernel

/-- Zwei Verwaltungsstrafen: Ein Antrag ab dem 14. Dezember 2024 scheitert, einer davor ist `offen`. -/
theorem verlaengerung_alt_ohne_verlaesslichkeit :
    (⟨⟨2024, 12, 13⟩, ⟨2025, 1, 31⟩, some ⟨2024, 3, 1⟩, ⟨[], [⟨2022, 1, 1⟩, ⟨2023, 1, 1⟩]⟩⟩ : Verlaengerung).ergebnis
      = some .offen ∧
    (⟨⟨2024, 12, 14⟩, ⟨2025, 1, 31⟩, some ⟨2024, 3, 1⟩, ⟨[], [⟨2022, 1, 1⟩, ⟨2023, 1, 1⟩]⟩⟩ : Verlaengerung).ergebnis
      = some .nein := by decide +kernel

/-- Anträge vor dem 12. August 2015 sind nicht beantwortet. -/
example : (⟨⟨2015, 8, 11⟩, ⟨2015, 9, 30⟩, some ⟨2015, 1, 1⟩, ⟨[], []⟩⟩ : Verlaengerung).ergebnis = none ∧
    (⟨⟨2015, 8, 12⟩, ⟨2015, 9, 30⟩, some ⟨2015, 1, 1⟩, ⟨[], []⟩⟩ : Verlaengerung).ergebnis = some .ja := by decide +kernel

/-- Muster: erster Antrag am 10. März 2027 mit Berufsausbildung vom 10. März 2021 (genau sechs Jahre). -/
def musterErstantrag : Erstantrag :=
  { antragstag := ⟨2027, 3, 10⟩, nachweis := .berufsausbildung, abschluss := ⟨2021, 3, 10⟩, vorgeschichte := ⟨[], []⟩ }

example : musterErstantrag.stattgeben = some .ja := by decide +kernel

/-- Einen Tag später ist die Ausbildung älter als sechs Jahre: ohne durchgehende Tätigkeit `nein`, mit ihr `offen`. -/
example : ({ musterErstantrag with antragstag := ⟨2027, 3, 11⟩, durchgehendTaetig := .nein } : Erstantrag).stattgeben
      = some .nein ∧
    ({ musterErstantrag with antragstag := ⟨2027, 3, 11⟩, durchgehendTaetig := .ja } : Erstantrag).stattgeben
      = some .offen := by decide +kernel

/-- Zurückgerechnet wird nicht verschoben: Sechster Jahrestag am Samstag (13. März 2027), am Montag ist die Ausbildung älter. -/
example : ({ musterErstantrag with abschluss := ⟨2021, 3, 13⟩, antragstag := ⟨2027, 3, 13⟩, durchgehendTaetig := .nein } :
      Erstantrag).stattgeben = some .ja ∧
    ({ musterErstantrag with abschluss := ⟨2021, 3, 13⟩, antragstag := ⟨2027, 3, 15⟩, durchgehendTaetig := .nein } :
      Erstantrag).stattgeben = some .nein := by decide +kernel

/-- Eine Fachschule im Ausland zählt ohne Anerkennung nicht, ein Kurs eines anderen Landes nur mit nachgewiesenem Inhalt. -/
example : ({ musterErstantrag with nachweis := .fachschule false } : Erstantrag).stattgeben = some .nein ∧
    Nachweis.zaehlt (.fachschule true) = true ∧ Nachweis.zaehlt (.fortbildungAnderesLand false) = false ∧
    Nachweis.zaehlt (.fortbildungAnderesLand true) = true ∧ Nachweis.zaehlt .anerkannt = true := by decide +kernel

/-- Vor dem 14. Dezember 2024 ist der Erstantrag nicht beantwortet. -/
example : ({ musterErstantrag with antragstag := ⟨2024, 12, 13⟩ } : Erstantrag).stattgeben = none := by decide +kernel

/-- Eine Verurteilung aus 2025 schließt die Verlässlichkeit aus, sie führt zur Entziehung. -/
example : entziehung ⟨[⟨2025, 2, 1⟩], []⟩ ⟨2027, 1, 4⟩ = .ja ∧ entziehung ⟨[], []⟩ ⟨2027, 1, 4⟩ = .nein := by decide

/-- Bescheinigung aus Niederösterreich ohne Lichtbild: ohne Ausweis fehlt etwas. -/
example : (⟨true, true, false⟩ : Mitfuehren).verstoesse = [.lichtbild1000] ∧
    (⟨true, false, false⟩ : Mitfuehren).verstoesse = [.bescheinigung1000, .lichtbild1000] ∧
    (⟨true, true, true⟩ : Mitfuehren).verstoesse = [] ∧
    ersetztWiener true true false .ja = .ja ∧ ersetztWiener false true false .ja = .nein ∧
    ersetztWiener true false false .ja = .nein ∧ ersetztWiener true true true .ja = .nein ∧
    ersetztWiener true true false .nein = .nein ∧ ersetztWiener true true false .offen = .offen := by decide

end AustrianLawLean.WrPSMG.Bescheinigung
