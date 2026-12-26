import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# NÖ LVBG: Ersatz der Aus- und Weiterbildungskosten und Verjährung (§§ 60a, 42)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am
25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 60a (`LNO40074335`, seit
10. Dezember 2024), § 42 (`LNO40006140`),
§ 71 Abs 16 (`LNO40085439`).

Zitate:
* **§ 60a Abs 1**: „Ein Vertragsbediensteter hat dem Land NÖ im Fall des Endens des Dienstverhältnisses durch - einverständliche Lösung
  mit Ausnahme einer solchen gemäß § 60 Abs. 3, - Kündigung oder - vorzeitige Auflösung die bis zum Beendigungszeitpunkt aufgewendeten
  Aus- und Weiterbildungskosten zu ersetzen, wenn diese den Betrag von € 2.500,– (Freigrenze) übersteigen. Der Ersatz der Aus- und
  Weiterbildungskosten reduziert sich pro vollendetem Kalendermonat des Dienstverhältnisses nach dem jeweiligen Monat der Beendigung
  der Ausbildung um ein Sechzigstel.“
* **§ 60a Abs 2**: „Wird die Aus- und Weiterbildung vom Vertragsbediensteten ohne wichtigen Grund abgebrochen, so sind die bis zu diesem
  Zeitpunkt entstandenen Aus- und Weiterbildungskosten zu ersetzen.“
* **§ 60a Abs 3**: „Der Ersatz der Aus- und Weiterbildungskosten entfällt insoweit, als 1. die Aus- und Weiterbildung mehr als fünf
  Jahre vor Beendigung des Dienstverhältnisses geendet hat“; 2. das Land aus den Gründen des § 61 Abs 2 lit d und f beendet hat oder
  der Bedienstete begründet vorzeitig ausgetreten ist; 3. der Bedienstete „innerhalb von sechs Jahren nach der Geburt“ eines eigenen,
  angenommenen oder in unentgeltliche Pflege übernommenen Kindes, das noch lebt, „freiwillig aus dem Dienstverhältnis ausscheidet“;
  4. „die Rückerstattung für den Vertragsbediensteten ausnahmsweise eine unbillige Härte darstellt, wobei das Land den Rückersatz
  teilweise oder zur Gänze nachsehen kann.“
* **§ 60a Abs 6**: „Der Anspruch auf Ersatz der Aus- und Weiterbildungskosten verjährt nach drei Jahren ab der Auflösung des
  Dienstverhältnisses.“
* **§ 42**: „Der Anspruch auf Geldleistungen nach diesem Gesetz verjährt, wenn er nicht innerhalb von drei Jahren gerichtlich geltend
  gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Aufwand entstanden war.“;
  „Das Recht auf Rückforderung zu Unrecht entrichteter Leistungen verjährt nach drei Jahren ab ihrer Entstehung.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

`ersatz` nimmt den Tag des Endes des Dienstverhältnisses und gibt vor dem 10. Dezember 2024 `none`: Die Fassung davor sagt nur
‚den Betrag von € 2.500,– übersteigen‘, ohne ‚(Freigrenze)‘, und ist nach dem Rechtssatz unten anders zu rechnen (Freibetrag); noch
frühere Fassungen kennen die Ausnahme der einverständlichen Lösung nach § 60 Abs 3 nicht, und § 71 Abs 16 wendet auf
Dienstverhältnisse, die vor 2015 endeten, eine noch ältere Fassung an. Die Verjährung nimmt den Tag, ab dem sie läuft, und gibt
vor 2015 `none`.

## Rechtsprechung

Abgefragt am 25. 12. 2026 mit ‚NÖ LVBG‘ (Justiz sieben, Vwgh zwei Rechtssätze): keiner zu §§ 42 oder 60a. Zum gleichlautenden
§ 94 Abs 1 NÖ Landes-Bedienstetengesetz in der früheren Fassung ohne ‚(Freigrenze)‘: OGH 8 ObA 57/15p, RS0131212
(ECLI:AT:OGH0002:2016:RS0131212): »Beim Grenzbetrag von 2.500 EUR handelt es sich um einen Freibetrag, der durch Abzug von den
aufgewendeten Ausbildungskosten zu berücksichtigen ist.« Ob das Gleiche für den § 60a in der damaligen Fassung gilt, ist eine
**Analogie**; deshalb rechnet das Modell vor dem 10. Dezember 2024 nicht.

## Befunde

* **Seit dem 10. Dezember 2024 ist es eine Freigrenze** (`freigrenze_grenze`): 2 500 Euro sind frei, 2 500,01 Euro sind ganz zu ersetzen.
* **Nach 60 vollendeten Monaten ist nichts mehr zu ersetzen** (`ersatz_null_nach_60`), auch ohne die Fünfjahresregel des Abs 3 Z 1.
* **Der Ersatz sinkt mit jedem vollendeten Monat nie wieder** (`rest_monoton_noelvbg`).
* **Die unbillige Härte lässt die Höhe offen**: Das Modell gibt eine Obergrenze, nicht null (`haerte_offen`).

## Lesarten

* Die Freigrenze wird an den bis zum Ende aufgewendeten Kosten vor der Sechzigstel-Kürzung gemessen.
* Z 4: Der Einleitungssatz sagt ‚entfällt insoweit, als‘, Z 4 fügt ‚kann … nachsehen‘ an. Ob bei feststehender Härte ein Anspruch
  auf Entfall besteht, lässt das Modell offen (Obergrenze).
* Vollendete Kalendermonate nach dem Monat der Ausbildungsbeendigung: Der Monat des Endes des Dienstverhältnisses zählt nur, wenn
  dieses am Monatsletzten endet.
* ‚Innerhalb von sechs Jahren nach der Geburt‘ reicht vom Tag der Geburt bis einschließlich zum sechsten Geburtstag (§ 902 Abs 2
  ABGB analog); wird das Kind erst nach dem Ende geboren, gilt die Ausnahme nicht (`kind_nach_dem_ende`). Der Tag des Ausscheidens
  ist kein Fristende für eine Handlung; er wird nicht verschoben.
* Der Ersatz ist als Zähler über 60 angegeben (Cent), weil der Text keine Rundung regelt.
* Die Verjährungsfrist endet am rechnerischen Tag oder, falls der § 903 ABGB auch gilt, am nächsten Werktag; dazwischen offen.

## Nicht modelliert

* Schwangerschaft beim Ausscheiden: Keine Ziffer des § 60a Abs 3 nennt sie. In Frage kommen der begründete vorzeitige Austritt
  (Z 2 lit b mit § 63 Abs 5, etwa wegen der Gesundheit; Eingabe `grundZ2`) und die unbillige Härte (Z 4). Im NÖ
  Mutterschutz-Landesgesetz fand die Volltextsuche des RIS am 26. 12. 2026 weder ‚Austritt‘ noch ‚Ausbildungskosten‘.
* § 60a Abs 2 (Abbruch ohne wichtigen Grund, vom Bediensteten zu vertretende Erfolglosigkeit), Abs 4 (Zusammensetzung der
  Kosten: Eingabe als Summe), Abs 5 (Zeiten ohne Bezüge verlängern die Fünfjahresfrist: Die Funktion rechnet fünf Kalenderjahre
  und ist für Fälle mit solchen Zeiten nicht verwendbar).
* Mehrere Ausbildungen mit verschiedenen Enden: Die Funktion nimmt eine abgeschlossene Ausbildung (mehrere sachlich
  zusammenhängende Teile zählen als eine); die Freigrenze gilt für die Kosten insgesamt.
* Ob die Voraussetzungen des § 61 Abs 2 lit d und f oder des § 63 Abs 5 vorliegen (Eingaben).
* Sonstige Hemmung und Unterbrechung der Verjährung (§ 42 Satz 2): Steht eine fest, gibt `verjaehrt` `none`. Die Nichteinrechnung des
  Frühjahrs 2020 (§ 2 1. COVID-19-JuBG) ist gerechnet.
-/

-- Modultabelle: §§ 42, 60a NÖ LVBG (Ersatz der Ausbildungskosten, Verjährung) | `freigrenze_grenze`, `ersatz_null_nach_60`, `rest_monoton_noelvbg`, `haerte_offen`

namespace AustrianLawLean.NOeLVBG.Ausbildungskosten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Beginn der modellierten Fassung. -/
def fassungsbeginn : Datum := ⟨2024, 12, 10⟩

/-- Die Freigrenze des Abs 1 in Cent. -/
def freigrenzeCent : Nat := 250000

/-- Vollendete Kalendermonate des Dienstverhältnisses nach dem Monat `(ausbildungJahr, ausbildungMonat)` der Ausbildungsbeendigung
bis zum Ende `ende` (Lesart, siehe Kopf). -/
def vollendeteMonate (ausbildungsende ende : Datum) : Nat :=
  let letzter := decide (ende.tag = Datum.tageImMonat ende.jahr ende.monat)
  (12 * ende.jahr + ende.monat) + (if letzter then 1 else 0) - (12 * ausbildungsende.jahr + ausbildungsende.monat) - 1

/-- Ausbildung endet im Jänner 2026: Ende am 15. Februar: kein Monat; am 28. Februar: einer; am 31. Jänner 2031: 60. -/
theorem monate_beispiele_noelvbg :
    vollendeteMonate ⟨2026, 1, 20⟩ ⟨2026, 2, 15⟩ = 0 ∧ vollendeteMonate ⟨2026, 1, 20⟩ ⟨2026, 2, 28⟩ = 1 ∧
    vollendeteMonate ⟨2026, 1, 20⟩ ⟨2026, 1, 31⟩ = 0 ∧ vollendeteMonate ⟨2026, 1, 20⟩ ⟨2031, 1, 31⟩ = 60 := by decide

/-- Der Ersatz vor den Ausnahmen, als Zähler über 60 Cent: nichts unter oder an der Freigrenze, sonst Kosten mal Restsechzigstel. -/
def restZaehler (kostenCent monate : Nat) : Nat :=
  if kostenCent ≤ freigrenzeCent then 0 else kostenCent * (60 - monate)

/-- 2 500 Euro sind frei, ein Cent mehr ist ganz zu ersetzen (bei 0 Monaten 60/60). -/
theorem freigrenze_grenze : restZaehler 250000 0 = 0 ∧ restZaehler 250001 0 = 250001 * 60 ∧ restZaehler 600000 30 = 600000 * 30 := by
  decide

/-- Nach 60 vollendeten Monaten ist nichts mehr zu ersetzen. -/
theorem ersatz_null_nach_60 (k m : Nat) (h : 60 ≤ m) : restZaehler k m = 0 := by
  unfold restZaehler
  split
  · rfl
  · have : 60 - m = 0 := by omega
    rw [this, Nat.mul_zero]

example : restZaehler 1000000 61 = 0 := ersatz_null_nach_60 1000000 61 (by omega)

/-- Mehr vollendete Monate ergeben nie einen höheren Ersatz. -/
theorem rest_monoton_noelvbg (k a b : Nat) (h : a ≤ b) : restZaehler k b ≤ restZaehler k a := by
  unfold restZaehler
  split
  · exact Nat.le_refl _
  · exact Nat.mul_le_mul_left _ (by omega)

example : restZaehler 500000 12 ≤ restZaehler 500000 3 := rest_monoton_noelvbg 500000 3 12 (by omega)

/-- Wie das Dienstverhältnis endete. -/
inductive Endart where
  /-- Einverständliche Lösung außer nach § 60 Abs 3. -/
  | einvernehmlich
  /-- Einverständliche Lösung nach § 60 Abs 3 (Pensionsanspruch). -/
  | einvernehmlichPension
  /-- Kündigung. -/
  | kuendigung
  /-- Vorzeitige Auflösung (Entlassung oder Austritt). -/
  | vorzeitig
  /-- Sonstiges (Zeitablauf, Übernahme, Verhinderung, Alter, Tod). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Lage beim Ende. Alle Angaben sind Tatsachen, außer der Härte. -/
structure Lage where
  /-- Art des Endes. -/
  art : Endart
  /-- Land NÖ aus den Gründen des § 61 Abs 2 lit d oder f, oder begründeter Austritt nach § 63 Abs 5 (Abs 3 Z 2)? -/
  grundZ2 : Bool
  /-- Freiwillig ausgeschieden (Abs 3 Z 3)? -/
  freiwillig : Bool
  /-- Geburtstag des jüngsten noch lebenden eigenen, angenommenen oder gepflegten Kindes, falls vorhanden. -/
  kindGeboren : Option Datum
  /-- Stellt die Rückerstattung eine unbillige Härte dar (Abs 3 Z 4)? -/
  haerte : Wertung

/-- Abs 3 Z 3: Freiwilliges Ausscheiden ab der Geburt des Kindes bis zum sechsten Geburtstag. -/
def kinderAusnahme (l : Lage) (ende : Datum) : Bool :=
  l.freiwillig && match l.kindGeboren with
    | none => false
    | some g => Datum.le g ende && Datum.le ende (Datum.plusJahre g 6)

/-- Was zu ersetzen ist. -/
inductive Ergebnis where
  /-- Kein Ersatz. -/
  | keiner
  /-- Ersatz in Sechzigstel-Cent: Betrag = `zaehler / 60`. -/
  | ersatz (zaehler : Nat)
  /-- Höchstens dieser Betrag: Die Härte erlaubt Nachsicht („kann“) oder ist offen. -/
  | hoechstens (zaehler : Nat)
  deriving DecidableEq, Repr

/-- § 60a Abs 1 und Abs 3 Z 1 bis 4. `ausbildungsende` ist das Ende der Ausbildung (bei mehreren Teilen das des letzten);
`stichtag` ist der Tag des Endes des Dienstverhältnisses; `none` vor dem Fassungsbeginn und wenn die Ausbildung erst nach dem Ende
abgeschlossen sein soll (die Funktion rechnet eine abgeschlossene Ausbildung). -/
def ersatz (ausbildungsende stichtag : Datum) (kostenCent : Nat) (l : Lage) : Option Ergebnis :=
  if Datum.lt stichtag fassungsbeginn || Datum.lt stichtag ausbildungsende then none else
  some <|
    if l.art = .sonstiges ∨ l.art = .einvernehmlichPension then .keiner
    else if l.grundZ2 || kinderAusnahme l stichtag || Datum.lt (Datum.plusJahre ausbildungsende 5) stichtag then .keiner
    else
      let r := restZaehler kostenCent (vollendeteMonate ausbildungsende stichtag)
      if r = 0 then .keiner
      else match l.haerte with
        | .nein => .ersatz r
        | .ja => .hoechstens r
        | .offen => .hoechstens r

/-- Beispiel: Kündigung ohne Ausnahmen. -/
def beispielLage : Lage := ⟨.kuendigung, false, false, none, .nein⟩

/-- Ohne Kind keine Kinderausnahme; einen Tag vor fünf Jahren ist noch ein Sechzigstel zu ersetzen. -/
theorem ausnahme_ohne_kind_und_letzter_monat :
    kinderAusnahme { beispielLage with freiwillig := true } ⟨2026, 1, 31⟩ = false ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2030, 1, 19⟩ 600000 beispielLage = some (.ersatz 600000) := by decide +kernel

/-- 6 000 Euro, Ausbildung im Jänner 2025, Ende am 31. Jänner 2026 (12 Monate): 48/60 = 4 800 Euro. Pensionslösung, Zeitablauf und
Z 2: nichts; vor dem 10. Dezember 2024 `none`. -/
theorem ersatz_beispiele_noelvbg :
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 beispielLage = some (.ersatz (600000 * 48)) ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 { beispielLage with art := .einvernehmlichPension } = some .keiner ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 { beispielLage with art := .sonstiges } = some .keiner ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 { beispielLage with grundZ2 := true } = some .keiner ∧
    ersatz ⟨2024, 1, 20⟩ ⟨2024, 12, 9⟩ 600000 beispielLage = none ∧
    ersatz ⟨2024, 1, 20⟩ ⟨2024, 12, 10⟩ 600000 beispielLage = some (.ersatz (600000 * 50)) := by decide

/-- Abs 3 Z 3 an der Grenze: Am sechsten Geburtstag noch frei, am Tag danach nicht. Ohne freiwilliges Ausscheiden gilt die
Ausnahme nicht. -/
theorem kind_grenze :
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 3, 15⟩ 600000 { beispielLage with freiwillig := true, kindGeboren := some ⟨2020, 3, 15⟩ } =
      some .keiner ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 3, 16⟩ 600000 { beispielLage with freiwillig := true, kindGeboren := some ⟨2020, 3, 15⟩ } =
      some (.ersatz (600000 * 47)) ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 3, 15⟩ 600000 { beispielLage with kindGeboren := some ⟨2020, 3, 15⟩ } =
      some (.ersatz (600000 * 47)) := by decide

/-- Abs 3 Z 3, unterer Rand: Geburt am Tag des Endes zählt, Geburt am Tag danach nicht. Eine Ausbildung, die erst nach dem Ende
abgeschlossen wird, rechnet die Funktion nicht. -/
theorem kind_nach_dem_ende :
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 3, 15⟩ 600000 { beispielLage with freiwillig := true, kindGeboren := some ⟨2026, 3, 15⟩ } =
      some .keiner ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 3, 15⟩ 600000 { beispielLage with freiwillig := true, kindGeboren := some ⟨2026, 3, 16⟩ } =
      some (.ersatz (600000 * 47)) ∧
    ersatz ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ 600000 beispielLage = some (.ersatz (600000 * 60)) ∧
    ersatz ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ 600000 beispielLage = none := by decide

/-- Abs 3 Z 4: Die Härte verpflichtet nicht zur Nachsicht; das Ergebnis ist eine Obergrenze. -/
theorem haerte_offen :
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 { beispielLage with haerte := .ja } = some (.hoechstens (600000 * 48)) ∧
    ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 { beispielLage with haerte := .offen } = some (.hoechstens (600000 * 48)) := by
  decide

/-- §§ 42, 60a Abs 6: Ist am `tag` drei Jahre nach `beginn` verjährt? `ja` nach dem spätesten Ende, `nein` bis zum rechnerischen
Tag, dazwischen offen. Die Zeit vom 22. März bis 30. April 2020 wird nicht eingerechnet (§ 2 1. COVID-19-JuBG, `NOR40221458`; **Lesart**,
dass § 42 eine Klagefrist in diesem Sinn ist). `gehemmt`: sonstige Hemmung oder Unterbrechung nach bürgerlichem Recht (nicht gerechnet). -/
def verjaehrt (k : Fristkalender) (beginn tag : Datum) (gehemmt : Wertung) : Option Wertung :=
  if beginn.jahr < 2015 ∨ tag.jahr < 2000 ∨ gehemmt ≠ .nein then none else
  let ohne := Datum.toTag (Datum.plusJahre beginn 3)
  let rechnerisch := ohne + Grundlagen.HemmungFruehjahr2020.tageMit .zivilrecht k false false (Datum.toTag beginn) ohne
  let spaet := ohne + Grundlagen.HemmungFruehjahr2020.tageMit .zivilrecht k false true (Datum.toTag beginn) ohne
  let verschoben := (Regel.zivilrecht.ende k spaet).spaet
  let t := Datum.toTag tag
  some (if t ≤ rechnerisch then .nein else if verschoben < t then .ja else .offen)

/-- Drei Jahre ab dem 15. März 2023 enden rechnerisch am Sonntag, dem 15. März 2026: bis dahin nicht verjährt, am Montag offen (§ 903
ABGB), ab Dienstag verjährt. Bei Hemmung rechnet das Modell nicht. -/
theorem verjaehrung_grenze_noelvbg :
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2023, 3, 15⟩ ⟨2026, 3, 15⟩ .nein = some .nein ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2023, 3, 15⟩ ⟨2026, 3, 16⟩ .nein = some .offen ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2023, 3, 15⟩ ⟨2026, 3, 17⟩ .nein = some .ja ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2023, 3, 15⟩ ⟨2026, 3, 17⟩ .ja = none ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2014, 3, 15⟩ ⟨2017, 3, 17⟩ .nein = none ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2019, 6, 1⟩ ⟨2022, 7, 11⟩ .nein = some .nein ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2019, 6, 1⟩ ⟨2022, 7, 12⟩ .nein = some .ja ∧
    verjaehrt Grundlagen.Fristende.kalender2026 ⟨2017, 3, 21⟩ ⟨2020, 4, 15⟩ .nein = some .offen := by decide +kernel

end AustrianLawLean.NOeLVBG.Ausbildungskosten
