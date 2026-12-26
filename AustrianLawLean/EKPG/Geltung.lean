import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.KBGG.ElternKindPass
import AustrianLawLean.KBGG.InkrafttretenUebergangValorisierung

/-!
# Eltern-Kind-Pass: Ab wann die neue Ordnung gilt und wer eine Sperre verantwortet (§ 16 EKPUV, § 50 Abs 38 KBGG, § 10 EKPG)

Quellen (RIS, abgerufen am 26. Dezember 2026, CC BY 4.0):

* **Eltern-Kind-Pass-Untersuchungsprogramm-Verordnung (EKPUV)**, Gesetzesnummer 20013273: § 16 (`NOR40281002`).
* **Kinderbetreuungsgeldgesetz (KBGG)**, Gesetzesnummer 20001474: § 50 (`NOR40279733`) Abs 38 (modelliert in
  `KBGG.InkrafttretenUebergangValorisierung`, hier verwendet).
* **eEltern-Kind-Pass-Gesetz (EKPG)**, Gesetzesnummer 20012320: § 10 (`NOR40254559`).

Zitate:
* **§ 16 Abs 1 EKPUV:** „Diese Verordnung tritt mit 1. Oktober 2026 in Kraft und ist auf Schwangerschaften und Geburten
  nach dem 30. September 2026 anzuwenden. Diese Verordnung ist auch für Schwangere und Kinder anzuwenden, die bis zu
  diesem Zeitpunkt vom Anwendungsbereich der Mutter-Kind-Pass-Verordnung 2002 (MuKiPassV), BGBl. II Nr. 470/2001,
  erfasst waren.“
* **§ 50 Abs 38 Satz 1 KBGG:** „§ 7 Abs. 4, § 24c Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2023 sowie
  § 7 Abs. 1 in der Fassung des Art. 4 Z 3 und § 24e in der Fassung des Art. 4 Z 9 des genannten Bundesgesetzes treten mit
  1. Oktober 2026 in Kraft und sind auf die nach dem 30. September 2026 ärztlich bestätigten Schwangerschaften und die
  daraus hervorgehenden Kinder sowie auf alle Geburten ab 1. März 2027 anzuwenden.“
* **§ 10 EKPG:** „(1) Personen, die die ihnen zugestehenden Rechte gemäß § 8 Abs. 2 Z 5 und Abs. 3 Z 5 in Verbindung mit
  § 9 Abs. 1 ausüben, dürfen dadurch weder im Zugang zur medizinischen Versorgung, noch hinsichtlich der Kostentragung
  benachteiligt werden.“ und „sollte durch die Ausübung dieser Rechte das Kinderbetreuungsgeld nicht in voller Höhe gewährt
  werden, so liegt die Verantwortung für diese Umstände bei der Person, die diese Rechte ausgeübt hat.“

## Geltungsbeginn

Die EKPUV gilt seit 1. Oktober 2026 (§ 16 Abs 1). Für das Kinderbetreuungsgeld verweist § 7 Abs 1 KBGG in der neuen Fassung
erst für die in § 50 Abs 38 genannten Fälle auf das Programm nach dem EKPG.

## Lesarten und Annahmen

* **Kinderbetreuungsgeld in den übrigen Fällen:** Greift § 50 Abs 38 Satz 1 nicht (Geburt vor dem 1. März 2027 ohne ärztliche
  Bestätigung nach dem 30. September 2026), richtet sich der Anspruch nicht nach § 7 Abs 1 in der neuen Fassung. Welche
  Untersuchungen dann gelten, beantwortet das Modell nicht (`offen`): Die EKPUV ist nach § 16 Abs 1 Satz 2 auch auf früher
  erfasste Personen anzuwenden, die Mutter-Kind-Pass-Verordnung 2002 ist außer Kraft, und ihr Inhalt ist nicht modelliert.
* **§ 16 Abs 1:** Das Modell prüft die Geburt. Eine Geburt nach dem 30. September 2026 ist erfasst; für frühere Geburten
  kommt es darauf an, ob das Kind von der Mutter-Kind-Pass-Verordnung 2002 erfasst war (Eingabe als Wertung, weil deren
  Anwendungsbereich nicht modelliert ist).
* **§ 10 Abs 2 EKPG:** Liegt die Verantwortung bei der Person, die gesperrt hat, so liest das Modell das als „zu vertreten“ im
  Sinn des § 7 Abs 3 Z 1 und § 24c Abs 2 Z 1 KBGG. Der Wortlaut sagt das nicht ausdrücklich. Das Nachbringen der
  Bestätigungen (§ 7 Abs 3 Z 2, § 24c Abs 2 Z 2 KBGG) bleibt offen.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (RIS, Justiz, nur Rechtssätze): `ris.py judikatur "EKPG"` (0 Treffer) und
`ris.py judikatur "KBGG §50" --suchworte "Untersuchungsprogramm"` (0 Treffer). Zu § 16 EKPUV nichts Eigenes abgefragt (die
Verordnung gilt seit 1. Oktober 2026); VwGH und VfGH nicht abgefragt.

## Befunde

* **`kbgErfuellt` ist nicht in jedem Fall der Maßstab für das Kinderbetreuungsgeld** (`untersuchungenFuerKbg_vor_maerz`,
  `untersuchungenFuerKbg_ab_maerz`): Bei einer Geburt vor dem 1. März 2027 aus einer bis 30. September 2026 bestätigten
  Schwangerschaft gibt das Modell für jeden Verlauf und Nachweis `offen`; ab 1. März 2027 gilt `kbgErfuellt` für jede Geburt.
* **Wer durch eine Sperre den Nachweis verhindert, kann sich nicht auf fehlendes Vertretenmüssen berufen**
  (`sperre_nie_offen`, Lesart zu § 10 Abs 2): Die Antwort hängt dann nur noch an rechtzeitigem, elektronischem oder
  nachgebrachtem Nachweis.

## Nicht modelliert

* @nicht-modelliert 20012320/p10/abs1: Verbot der Benachteiligung bei medizinischer Versorgung und Kosten: ein Verbot ohne
  Zahl, Frist oder Ausnahme.
* @nicht-modelliert 20013273/p16/abs1/satz1: Inkrafttreten am 1. Oktober 2026 und Anwendung auf Schwangerschaften und Geburten
  nach dem 30. September 2026; die Geburten rechnet `ekpuvAnwendbar`, die noch andauernden Schwangerschaften nicht.
* @nicht-modelliert 20013273/p16/abs1/satz3: Außerkrafttreten der Mutter-Kind-Pass-Verordnung 2002.
* Der Inhalt der Mutter-Kind-Pass-Verordnung 2002.
* Die Verantwortung dafür, dass ein Gesundheitsdiensteanbieter wegen der Sperre einen wesentlichen Umstand nicht kennt
  (§ 10 Abs 2 erster Fall): Haftungsfrage, nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 EKPUV, § 50 Abs 38 KBGG, § 10 EKPG | `untersuchungenFuerKbg_vor_maerz`, `untersuchungenFuerKbg_ab_maerz`, `sperre_nie_offen`

namespace AustrianLawLean.EKPG.Geltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.KBGG.InkrafttretenUebergangValorisierung (Bestaetigung Abs38 abs38Anzuwenden)
open AustrianLawLean.KBGG.ElternKindPass (Nachweise vollerAnspruch abs2Erfuellt nachweispflichtEntfaellt nachbringenGenuegt
  unverschuldet ausnahme musterNichts)
open AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto (Auslegung)

/-- § 16 Abs 1 Satz 1 EKPUV: Tag des Inkrafttretens der Verordnung. -/
def ekpuvInkrafttreten : Datum := ⟨2026, 10, 1⟩

/-- § 16 Abs 1 Sätze 1 und 2 EKPUV: Ist die Verordnung auf das an `geburt` geborene Kind anzuwenden? Nach dem 30. September
    2026 geboren: `ja`; sonst nach der Wertung, ob das Kind von der Mutter-Kind-Pass-Verordnung 2002 erfasst war.
    Satz 1 nennt auch Schwangerschaften; die prüft diese Funktion nicht.
    @key 20013273/p16/abs1/satz2 -/
def ekpuvAnwendbar (geburt : Datum) (vonMuKiPassVErfasst : Wertung) : Wertung :=
  if Datum.le ekpuvInkrafttreten geburt then .ja else vonMuKiPassVErfasst

/-- *Ausgewiesen* (entfaltet die Definition): Für Geburten nach dem 30. September 2026 kommt es auf die Mutter-Kind-Pass-Verordnung 2002 nicht an. -/
theorem ekpuv_neue_geburt (geburt : Datum) (w : Wertung) (h : Datum.le ekpuvInkrafttreten geburt = true) :
    ekpuvAnwendbar geburt w = .ja := by
  simp [ekpuvAnwendbar, h]

example : ekpuvAnwendbar ⟨2026, 10, 1⟩ .nein = .ja := ekpuv_neue_geburt _ _ (by decide)

/-- Die Grenze: am 30. September 2026 geboren kommt es auf die Wertung an, am 1. Oktober nicht mehr. -/
theorem ekpuv_grenze :
    ekpuvAnwendbar ⟨2026, 9, 30⟩ .nein = .nein ∧ ekpuvAnwendbar ⟨2026, 9, 30⟩ .offen = .offen ∧
    ekpuvAnwendbar ⟨2026, 9, 30⟩ .ja = .ja ∧ ekpuvAnwendbar ⟨2026, 10, 1⟩ .nein = .ja := by
  decide

/-- § 7 Abs 1 KBGG mit § 50 Abs 38 Satz 1: Sind die für das Kinderbetreuungsgeld in voller Höhe nötigen Untersuchungen
    vorgenommen? Nur wenn die neue Fassung anzuwenden ist, entscheidet `kbgErfuellt`; sonst `offen` (Kopf, Lesarten). Die
    Nachweise und ihre Fristen prüft `KBGG.ElternKindPass`. -/
def untersuchungenFuerKbg (bestaetigt : Bestaetigung) (geburt : Datum) (v : Verlauf) (n : Nachweis) : Wertung :=
  match abs38Anzuwenden bestaetigt geburt with
  | .anzuwenden => kbgErfuellt v n
  | _ => .offen

/-- **Satz (§ 50 Abs 38 Satz 1 KBGG):** Geburt vor dem 1. März 2027 aus einer am `d` bis 30. September 2026 bestätigten
    Schwangerschaft: Die neue Prüfung entscheidet nicht, gleich was nachgewiesen ist. -/
theorem untersuchungenFuerKbg_vor_maerz (d geburt : Datum) (v : Verlauf) (n : Nachweis)
    (hg : Datum.le ⟨2027, 3, 1⟩ geburt = false) (hd : Datum.lt ⟨2026, 9, 30⟩ d = false) :
    untersuchungenFuerKbg (.amTag d) geburt v n = .offen := by
  unfold untersuchungenFuerKbg abs38Anzuwenden
  cases h : Datum.lt geburt ⟨2026, 10, 1⟩ <;> simp [hg, hd]

example : untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 2, 28⟩ musterRegelverlauf allesRechtzeitig = .offen :=
  untersuchungenFuerKbg_vor_maerz _ _ _ _ (by decide) (by decide)

/-- **Satz (§ 50 Abs 38 Satz 1 KBGG):** Ab einer Geburt am 1. März 2027 entscheidet die Prüfung nach der EKPUV, gleich wann
    die Schwangerschaft bestätigt wurde. -/
theorem untersuchungenFuerKbg_ab_maerz (b : Bestaetigung) (geburt : Datum) (v : Verlauf) (n : Nachweis)
    (hg : Datum.le ⟨2027, 3, 1⟩ geburt = true) : untersuchungenFuerKbg b geburt v n = kbgErfuellt v n := by
  simp [untersuchungenFuerKbg, abs38Anzuwenden, hg]

example : untersuchungenFuerKbg .keine ⟨2027, 3, 1⟩ musterRegelverlauf allesRechtzeitig = .ja := by decide

/-- Die Grenzen beider Stichtage: Bestätigung am 30. September oder 1. Oktober 2026, Geburt am 28. Februar oder 1. März
    2027; ohne bekannte Bestätigung offen, ab 1. März entschieden. -/
theorem untersuchungenFuerKbg_grenzen :
    untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 2, 28⟩ musterRegelverlauf allesRechtzeitig = .offen ∧
    untersuchungenFuerKbg (.amTag ⟨2026, 10, 1⟩) ⟨2027, 2, 28⟩ musterRegelverlauf allesRechtzeitig = .ja ∧
    untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 3, 1⟩ musterRegelverlauf allesRechtzeitig = .ja ∧
    untersuchungenFuerKbg .unbekannt ⟨2027, 2, 28⟩ musterRegelverlauf allesRechtzeitig = .offen ∧
    untersuchungenFuerKbg .unbekannt ⟨2027, 3, 1⟩ musterRegelverlauf allesRechtzeitig = .ja := by
  decide

/-- § 10 Abs 2 EKPG (Lesart, siehe Kopf): Unterbleibt der Nachweis, weil die Person den Zugriff gesperrt hat, ist das nicht
    „nicht zu vertreten“; die übrigen Angaben bleiben.
    @key 20012320/p10/abs2 -/
def nachSperre (n : Nachweise) : Nachweise := { n with nichtZuVertreten := .nein }

/-- **Satz:** Nach einer Sperre ist das Ergebnis nie offen: Es zählt nur noch, ob nach Abs 2 nachgewiesen wurde, die
    Nachweispflicht entfallen ist oder die Nachweise rechtzeitig nachgebracht wurden. -/
theorem sperre_nie_offen (a : Auslegung) (n : Nachweise) :
    vollerAnspruch a (nachSperre n) =
      Wertung.ofBool (abs2Erfuellt n || nachweispflichtEntfaellt n || nachbringenGenuegt a n) := by
  have hu : unverschuldet a (nachSperre n) = .nein := by
    cases a <;> cases h : n.hinderungInNachweisfrist <;> simp [unverschuldet, nachSperre, h]
  have h1 : abs2Erfuellt (nachSperre n) = abs2Erfuellt n := rfl
  have h2 : nachweispflichtEntfaellt (nachSperre n) = nachweispflichtEntfaellt n := rfl
  have h3 : nachbringenGenuegt a (nachSperre n) = nachbringenGenuegt a n := rfl
  unfold vollerAnspruch ausnahme
  rw [hu, h1, h2, h3]
  cases abs2Erfuellt n || nachweispflichtEntfaellt n <;> cases nachbringenGenuegt a n <;> rfl

example (a : Auslegung) : vollerAnspruch a (nachSperre { musterNichts with nichtZuVertreten := .ja }) = .nein := by
  cases a <;> decide

/-- Gegenprobe: Ohne Sperre entschuldigt ein nicht zu vertretender Grund, nach ihr nicht mehr. -/
theorem sperre_beispiel :
    vollerAnspruch .wortlaut { musterNichts with nichtZuVertreten := .ja } = .ja ∧
    vollerAnspruch .wortlaut (nachSperre { musterNichts with nichtZuVertreten := .ja }) = .nein := by
  decide

end AustrianLawLean.EKPG.Geltung
