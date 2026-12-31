import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Aufzeichnungen über die Verwendung (§ 3 Abs 8, § 22b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`), § 3 in der
Fassung `LST40036114` und § 22b `LST40036117` (beide LGBl. Nr. 48/2026, seit 10. Juni 2026).

Zitate (wörtlich):
* **§ 3 Abs 8:** „Der berufliche Verwender von Pflanzenschutzmitteln hat Aufzeichnungen gemäß Art. 67 der Verordnung (EG) Nr.
  1107/2009 in Verbindung mit der Durchführungsverordnung (EU) 2023/564 zu führen. Diese Aufzeichnungen sind innerhalb von zwei Tagen
  nach Verwendung des Pflanzenschutzmittels durchzuführen. Werden die Aufzeichnungen nicht direkt im vorgeschriebenen elektronischen
  Format im Sinne des Art. 2 Nummer 13 der Richtlinie (EU) 2019/1024 erstellt, so sind sie spätestens 30 Tage nach dem Datum der
  Verwendung des Pflanzenschutzmittels in ein solches Format umzuwandeln. Die Aufzeichnungen sind mindestens für drei Jahre ab dem
  Datum der Verwendung aufzubewahren. Dies gilt auch für Verfügungsberechtigte, die Pflanzenschutzmittel von beruflichen Verwendern
  anwenden lassen.“
* **§ 22b Abs 1:** „Aufzeichnungen über die Verwendung von Pflanzenschutzmitteln im Zeitraum 1. Jänner 2026 bis 31. Dezember 2026
  müssen nicht in das vorgeschriebene elektronische Format nach § 8 umgewandelt werden.“
* **§ 22b Abs 2:** „Aufzeichnungen über die Verwendung von Pflanzenschutzmittel im Zeitraum 1. Jänner 2027 bis 31. Dezember 2029, die
  nicht direkt im vorgeschriebenen elektronischen Format nach § 8 erstellt werden, sind spätestens bis zum 30. Jänner des auf das Jahr
  der Verwendung des Pflanzenschutzmittels folgenden Jahres in ein solches Format umzuwandeln.“

* **§ 3 Abs 8 in den früheren Fassungen** (`LST40018064` und `LST40018063`, seit 31. Dezember 2014, gleich lautend): „Diese
  Aufzeichnungen sind innerhalb von zwei Tagen nach Anwendung des Pflanzenschutzmittels durchzuführen und mindestens drei Jahre
  aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die geltende Fassung des § 3 Abs 8 ist am 10. Juni 2026 in Kraft getreten (§ 23a Abs 5). Zwei Tage und drei Jahre galten schon in
den früheren Fassungen ab dem 31. Dezember 2014 und werden ab diesem Tag gerechnet, davor `offen`. § 22b Abs 1 befreit
ausdrücklich das ganze Jahr 2026 von der Umwandlung; für Verwendungen vor 2026 ist die Umwandlung `offen`.

## Rechtsprechung

Abgefragt im RIS (Titel ‚Steiermärkisches Pflanzenschutzmittelgesetz‘ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026): keine Entscheidung
mit diesem Gesetz als Fundstelle.

## Lesarten

* **„nach § 8“ in § 22b (mutmaßlicher Verweisfehler):** Das vorgeschriebene elektronische Format nennt § 3 Abs 8, nicht § 8
  („Sensibilisierung und Informationspflicht“). Auch das Landesgesetzblatt (LGBl. Nr. 48/2026) sagt „§ 8“. Gelesen wird § 22b als
  Übergang zur Umwandlungspflicht des § 3 Abs 8. Siehe die Fehlerseite.
* **„Dies gilt auch für Verfügungsberechtigte“:** gelesen für den ganzen Abs 8, nicht nur für den Satz davor.
* **Nach drei Jahren:** Das `nein` gilt nur für § 3 Abs 8; andere Aufbewahrungspflichten (etwa § 15 Abs 3) bleiben.
* **Zwei und 30 Tage:** Ende am zweiten bzw. 30. Tag nach dem Tag der Verwendung. Fällt es auf einen freien Tag, ist der nächste
  Werktag `offen`; ebenso beim 30. Jänner.
* **Aufbewahrung:** „mindestens für drei Jahre ab dem Datum der Verwendung“: bis einschließlich des dritten Jahrestags. Die
  früheren Fassungen nennen keinen Beginn der drei Jahre: bis zum dritten Jahrestag der Verwendung ist sicher aufzubewahren, bis
  zum dritten Jahrestag des letzten rechtzeitigen Eintrags (zwei Tage später) `offen`, danach nicht.

## Befunde

* **Für 2026 keine Umwandlung (`keine_umwandlung_2026`):** Aufzeichnungen über Verwendungen von 1. Jänner bis 31. Dezember 2026
  müssen nicht in das elektronische Format gebracht werden.
* **2027 bis 2029 bleibt Zeit bis 30. Jänner (`umwandlung_2027_bis_2029`):** statt der 30 Tage.

## Nicht modelliert

* **Art 67 der Verordnung (EG) Nr. 1107/2009 und Durchführungsverordnung (EU) 2023/564:** Inhalt und Format der Aufzeichnungen.
* **§ 15 Abs 3:** Aufbewahrung der Unterlagen im Überwachungsverfahren.
-/

-- Modultabelle: § 3 Abs 8, § 22b Stmk. PflSchMG 2012 (Aufzeichnungen: zwei Tage, elektronisches Format, drei Jahre) | `keine_umwandlung_2026`, `umwandlung_2027_bis_2029`

namespace AustrianLawLean.StmkPSMG.Aufzeichnungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)
open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag gilt die geltende Fassung des § 3 Abs 8 (§ 23a Abs 5). -/
def geltungsbeginn : Datum := ⟨2026, 6, 10⟩

/-- Ab diesem Tag galten zwei Tage und drei Jahre schon in den früheren Fassungen. -/
def fruehereFassungAb : Datum := ⟨2014, 12, 31⟩

/-- **Wer Aufzeichnungen führen muss** (§ 3 Abs 8 Satz 1 und Satz 5): berufliche Verwender und Verfügungsberechtigte, die von
    beruflichen Verwendern anwenden lassen. Als beruflich gilt nach § 2 Z 16 auch jede Person, die über eine
    Ausbildungsbescheinigung nach § 6 verfügt.

@key p3@LST40036114/abs8/satz1
@key p3@LST40036114/abs8/satz5 -/
def pflichtig (beruflicherVerwender laesstAnwenden : Bool) : Bool := beruflicherVerwender || laesstAnwenden

/-- **Ist eine Aufzeichnung am Tag `eintrag` rechtzeitig?** Innerhalb von zwei Tagen nach der Verwendung.

@key p3@LST40036114/abs8/satz2 -/
def aufgezeichnetRechtzeitig (verwendung eintrag : Datum) : Wertung :=
  if Datum.lt verwendung fruehereFassungAb then .offen
  else if Datum.lt eintrag verwendung then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (verwendung.plusTage 2) eintrag

/-- Der letzte Tag für die Umwandlung in das elektronische Format; `none` heißt: keine Umwandlung nötig (Verwendung 2026).
    Gemeint für Verwendungen ab 2026; für frühere Jahre kannte die damalige Fassung keine Umwandlung
    (`umgewandeltRechtzeitig` antwortet dort `offen`).

@key p3@LST40036114/abs8/satz3
@key p22b@LST40036117/abs1
@key p22b@LST40036117/abs2 -/
def umwandlungsfrist (verwendung : Datum) : Option Datum :=
  if verwendung.jahr = 2026 then none
  else if 2027 ≤ verwendung.jahr ∧ verwendung.jahr ≤ 2029 then some ⟨verwendung.jahr + 1, 1, 30⟩
  else some (verwendung.plusTage 30)

/-- **Ist die Pflicht zur Umwandlung am Tag `t` noch nicht verletzt?** Bei nicht direkt elektronisch erstellten Aufzeichnungen:
    Umwandlung am Tag `t` rechtzeitig. Direkt elektronische Aufzeichnungen und Verwendungen 2026 brauchen keine Umwandlung. -/
def umgewandeltRechtzeitig (direktElektronisch : Bool) (verwendung t : Datum) : Wertung :=
  if verwendung.jahr = 2026 then .ja
  else if Datum.lt verwendung geltungsbeginn then .offen
  else if direktElektronisch then .ja
  else match umwandlungsfrist verwendung with
    | none => .ja
    | some frist => Fristende.rechtzeitigMitOderOhneVerschiebung frist t

/-- **Muss die Aufzeichnung am Tag `t` noch aufbewahrt werden?** Drei Jahre ab dem Datum der Verwendung.

@key p3@LST40036114/abs8/satz4 -/
def aufzubewahren (verwendung t : Datum) : Wertung :=
  if Datum.lt verwendung fruehereFassungAb then .offen
  else if Datum.le t (verwendung.plusJahre 3) then .ja
  else if Datum.lt verwendung geltungsbeginn && Datum.le t ((verwendung.plusTage 2).plusJahre 3) then .offen
  else .nein

/-- Für Verwendungen im Jahr 2026 ist keine Umwandlung nötig, auch nicht bei Papieraufzeichnungen. -/
theorem keine_umwandlung_2026 (v t : Datum) (h : v.jahr = 2026) : umgewandeltRechtzeitig false v t = .ja := by
  unfold umgewandeltRechtzeitig
  rw [ite_eq_left h]

/-- Für Verwendungen 2027 bis 2029 endet die Frist am 30. Jänner des Folgejahres. -/
theorem umwandlung_2027_bis_2029 (v : Datum) (h1 : 2027 ≤ v.jahr) (h2 : v.jahr ≤ 2029) :
    umwandlungsfrist v = some ⟨v.jahr + 1, 1, 30⟩ := by
  unfold umwandlungsfrist
  have h0 : ¬ v.jahr = 2026 := by omega
  rw [ite_eq_right h0, ite_eq_left ⟨h1, h2⟩]

/-- Wer nicht beruflich verwendet und nicht anwenden lässt, muss keine Aufzeichnungen führen. -/
example : pflichtig false false = false ∧ pflichtig true false = true ∧ pflichtig false true = true := by decide

/-- Verwendung am Dienstag, 16. Juni 2026: bis Donnerstag, 18. Juni, aufzeichnen. -/
example : aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 18⟩ = .ja ∧
    aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 19⟩ = .nein := by decide +kernel

/-- Verwendung am Donnerstag, 17. September 2026: Der zweite Tag ist ein Samstag, Montag ist offen, Dienstag zu spät. -/
example : aufgezeichnetRechtzeitig ⟨2026, 9, 17⟩ ⟨2026, 9, 21⟩ = .offen ∧
    aufgezeichnetRechtzeitig ⟨2026, 9, 17⟩ ⟨2026, 9, 22⟩ = .nein := by decide +kernel

/-- Frühere Fassungen ab dem 31. Dezember 2014: Verwendung am Dienstag, 9. Juni 2026, bis Donnerstag, 11. Juni, aufzeichnen;
    vor dem 31. Dezember 2014 keine Antwort. -/
example : aufgezeichnetRechtzeitig ⟨2026, 6, 9⟩ ⟨2026, 6, 11⟩ = .ja ∧ aufgezeichnetRechtzeitig ⟨2026, 6, 9⟩ ⟨2026, 6, 12⟩ = .nein ∧
    aufgezeichnetRechtzeitig ⟨2014, 12, 30⟩ ⟨2014, 12, 30⟩ = .offen ∧
    aufgezeichnetRechtzeitig ⟨2014, 12, 31⟩ ⟨2014, 12, 31⟩ = .ja ∧
    aufzubewahren ⟨2014, 12, 30⟩ ⟨2015, 1, 1⟩ = .offen := by decide +kernel

/-- Verwendung am 1. Juli 2024 (frühere Fassung): bis 1. Juli 2027 aufbewahren, bis 3. Juli offen, danach nicht. -/
example : aufzubewahren ⟨2024, 7, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ aufzubewahren ⟨2024, 7, 1⟩ ⟨2027, 7, 3⟩ = .offen ∧
    aufzubewahren ⟨2024, 7, 1⟩ ⟨2027, 7, 4⟩ = .nein := by decide +kernel

/-- Verwendung 2027: Der 30. Jänner 2028 ist ein Sonntag. -/
example : umgewandeltRechtzeitig false ⟨2027, 5, 1⟩ ⟨2028, 1, 30⟩ = .ja ∧
    umgewandeltRechtzeitig false ⟨2027, 5, 1⟩ ⟨2028, 1, 31⟩ = .offen ∧
    umgewandeltRechtzeitig false ⟨2027, 5, 1⟩ ⟨2028, 2, 1⟩ = .nein := by decide +kernel

/-- Auch eine Verwendung im März 2026 braucht keine Umwandlung; eine Eintragung vor der Verwendung ist `offen`. -/
example : umgewandeltRechtzeitig false ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    aufgezeichnetRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen := by decide +kernel

/-- Ab 2030 wieder 30 Tage: Verwendung am 1. März 2030, letzter Tag 31. März 2030 (Sonntag). -/
example : umwandlungsfrist ⟨2030, 3, 1⟩ = some ⟨2030, 3, 31⟩ ∧
    umgewandeltRechtzeitig false ⟨2030, 3, 1⟩ ⟨2030, 4, 2⟩ = .nein ∧
    umgewandeltRechtzeitig true ⟨2030, 3, 1⟩ ⟨2030, 4, 2⟩ = .ja := by decide +kernel

/-- Aufbewahrung bis zum dritten Jahrestag (geltende Fassung). -/
example : aufzubewahren ⟨2026, 7, 1⟩ ⟨2029, 7, 1⟩ = .ja ∧ aufzubewahren ⟨2026, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by decide +kernel

/-- Die allgemeinen Sätze an Daten: Verwendung am 1. 7. 2026 und am 1. 5. 2028. -/
example : umgewandeltRechtzeitig false ⟨2026, 7, 1⟩ ⟨2029, 1, 1⟩ = .ja :=
  keine_umwandlung_2026 ⟨2026, 7, 1⟩ ⟨2029, 1, 1⟩ rfl

example : umwandlungsfrist ⟨2028, 5, 1⟩ = some ⟨2029, 1, 30⟩ :=
  umwandlung_2027_bis_2029 ⟨2028, 5, 1⟩ (by decide) (by decide)

/-- Grenztage der Fassungen: 31. 12. 2014, 10. 6. 2026; Verwendung 2025 kennt keine Umwandlung (`offen`). -/
example : aufzubewahren ⟨2014, 12, 31⟩ ⟨2014, 12, 31⟩ = .ja ∧
    aufzubewahren ⟨2026, 6, 9⟩ ⟨2029, 6, 10⟩ = .offen ∧
    aufzubewahren ⟨2026, 6, 10⟩ ⟨2029, 6, 11⟩ = .nein ∧
    umgewandeltRechtzeitig false ⟨2025, 5, 1⟩ ⟨2025, 5, 2⟩ = .offen := by decide +kernel

end AustrianLawLean.StmkPSMG.Aufzeichnungen
