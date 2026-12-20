import AustrianLawLean.Tanzschulen.Gemeinsam

/-!
# Steiermärkisches Tanzschulgesetz 2014: Ausschluss (§ 5 Abs 1 Z 1), Berechtigung nach Anzeige, Fortbetrieb (§§ 5, 7, 15); Fristen §§ 9, 14 nur zitiert

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001173, Fassung vom 20. Dezember 2026
(LGBl. Nr. 65/2014 in der Fassung LGBl. Nr. 68/2025; die zitierten Paragraphen gelten unverändert in der Stammfassung LGBl. Nr. 65/2014,
abgeglichen mit der Gesamtfassung vom 20. Dezember 2026).

Zitate (Dokumentnummern `LST…`):
* **§ 5 Abs 1 Z 1** (`LST40016826`, Auszug): „Gewerbsmäßiger Tanzunterricht darf nicht erteilt werden,
  wenn 1. die/der Anzeigende wegen einer gerichtlich strafbaren Handlung zu einer drei Monate
  übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen verurteilt wurde
  und die Verurteilung nicht getilgt ist.“
* **§ 7 Abs 2** (`LST40016828`, Auszug): „… hat die Bezirksverwaltungsbehörde Überprüfungen
  durchzuführen und im Fall der Nichterfüllung die Erteilung von Tanzunterricht binnen vier Monaten nach
  Erhalt der vollständigen Anzeige mit Bescheid zu untersagen.“
* **§ 7 Abs 1** (`LST40016828`): „Bei Vorliegen einer gemäß § 3 vollständigen Anzeige ist die/der
  Anzeigende berechtigt, Tanzunterricht in der angezeigten Form zu erteilen.“
* **§ 9 Abs 5** (`LST40016830`): „Scheidet die Geschäftsführerin/der Geschäftsführer aus, so ist binnen
  3 Monaten eine neue Geschäftsführerin/ein neuer Geschäftsführer zu bestellen.“
* **§ 14 Abs 1 Satz 3 und 4** (`LST40016835`, Auszug): „Der Rechtsübergang ist der
  Bezirksverwaltungsbehörde innerhalb einer Frist von sechs Monaten anzuzeigen. Die Berechtigung der
  Rechtsnachfolgerin/des Rechtsnachfolgers endigt nach Ablauf von sechs Monaten ab Eintragung der
  Umgründung im Firmenbuch, wenn der Rechtsübergang innerhalb dieser Frist nicht angezeigt wurde.“
* **§ 15 Abs 1 Z 3** (`LST40016836`, Auszug): „Kindern, Wahlkindern und Enkeln und Kindern der
  Wahlkinder bis zur Vollendung des 24. Lebensjahres unter den Voraussetzungen der Z. 2“.
* **§ 24 Abs 2** (`LST40016845`): „… mit Geldstrafen bis zu 2200 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer, siehe Dateikopf von
`WrTanzG/Bewilligung.lean`; keiner betrifft das Steiermärkische Tanzschulgesetz 2014 erkennbar) und
`--suchworte "Tanzschulgesetz" --gericht Lvwg` (1 Treffer, anderer Gegenstand). Die Modelle sind aus dem
Wortlaut gebildet.

## Befunde

* **Wortlaut nennt weder Vorsatz noch Rechtskraft:** Anders als § 4 Abs 1 Z 1 des Wiener Tanzschulgesetzes 1996 sagt § 5 Abs 1 Z 1 nur „verurteilt“. Ob
  Vorsatz oder Rechtskraft gemeint sind, ist eine offene Auslegungsfrage; das Modell führt beide Lesarten als Eingaben (ohne Voreinstellung) und die Tatsachen
  (vorsätzlich, rechtskräftig) als Felder der Verurteilung (`stmk_ausschluss_lesart`). Liegen beide vor, ist der Ausschluss in jeder Lesart gegeben; fehlt eines und
  ist es nach der Lesart verlangt, ist er nicht gegeben; sonst bleibt er offen. Ein Wert `some .nein` heißt nur ‚nicht nach Z 1 ausgeschlossen‘; Z 2 und Z 3 sind nicht modelliert.
* **Grenzen beidseitig (`stmk_ausschluss_grenze`):** Genau drei Monate und genau 180 Tagessätze schließen nicht aus; schon drei Monate und ein Tag oder 181 Tagessätze schließen aus.
  Eine getilgte Verurteilung schließt nie aus (`getilgt_nie_ausschluss`).
* **Berechtigung nach Anzeige (`stmk_berechtigung_grenze`):** Eine vollständige Anzeige berechtigt (§ 7 Abs 1). Die Bezirksverwaltungsbehörde hat „im Fall der Nichterfüllung die
  Erteilung von Tanzunterricht binnen vier Monaten nach Erhalt der vollständigen Anzeige mit Bescheid zu untersagen“ (Abs 2). Die Frist ist über `Grundlagen.Fristende` gerechnet
  (`Gemeinsam.untersagtBinnenMonaten`, `untersagungInFrist`). Was eine Untersagung bewirkt, sagt der Text nicht, weder die binnen der Frist noch die spätere; das Modell hat für jede
  Untersagung den Ausgang `offen` (`jede_untersagung_offen`), und ohne Untersagung ist die Berechtigung `ja`, wenn die Anzeige vollständig ist. Anders als das Wiener Gesetz knüpft das
  steirische die Berechtigung nicht an das Ausbleiben der Untersagung. `berechtigtNachAbs1` kennt den Ausschluss nach § 5 nicht und kann deshalb `ja` liefern, obwohl er feststeht;
  die praktische Antwort gibt `Gemeinsam.berechtigtW`.
* **Fortbetrieb durch Nachkommen bis 24 (`stmk_fortbetrieb_grenze`):** Das Alter rechnet aus Geburtstag und Stichtag (`Gemeinsam.fortfuehrungAlter`): vor dem 24. Geburtstag steht es nicht
  entgegen, am Geburtstag selbst ist es offen, danach steht es entgegen. Anders als im Wiener Recht nennt § 15 Abs 1 Z 3 auch Enkel. Ob die Altersgrenze für alle Gruppen oder nur
  für die zuletzt genannte (Kinder der Wahlkinder) gilt, ist eine Eingabe.

**Annahmen und Lesarten:**
* *Annahme (Freiheitsstrafe):* Die Freiheitsstrafe geht in ganzen Monaten und überzähligen Tagen ein (Tage unter einem Monat, höchstens 27). „Drei Monate übersteigend“
  heißt: mehr als drei Monate, oder genau drei Monate und mindestens ein Tag. Strafen in Wochen oder Jahren sind vorher umzurechnen; mehr überzählige Tage geben `none`.
* *Fristen:* Die Frist des § 7 Abs 2 („binnen vier Monaten nach Erhalt der vollständigen Anzeige“) ist über `Grundlagen.Fristende` gerechnet; ob ein auf einen freien Tag fallendes Ende
  verschoben wird, ist offen. Die Fristen der §§ 9 Abs 5 und 14 Abs 1 sind nur zitiert (Folge der Fristversäumnis nicht modelliert).
* *Rechtsprechung:* Gezeigt wurden 4 von 9 Vwgh-Treffern zu „Tanzschule“; die gezeigten betreffen andere
  Gesetze, die übrigen 5 sind nicht geprüft. Keine Abfrage des LVwG Steiermark.
* *Tatsachen als Eingabe:* Verurteilung, Strafe, Vorsatz, Rechtskraft, Tilgung und der Tag einer Untersagung sind Eingaben.

## Nicht modelliert

Nur die Stellen sind genannt; der Text dieser Bestimmungen ist, soweit nicht oben zitiert oder unten als gelesen genannt, nicht ausgewertet und
nichts über ihren Inhalt behauptet: § 1, § 2, §§ 3, 4, § 5 Abs 1 Z 2 und Z 3 und Abs 2 und 3, § 5 Abs 1 Z 1
Satz 2 („Bei Geldstrafen, die nicht in Tagessätzen bemessen sind, ist die Ersatzfreiheitsstrafe maßgebend.“,
`LST40016826`), § 6, § 7 Abs 2 im Übrigen, §§ 8, 9 (auch die Frist des Abs 5), §§ 10 bis 13, § 14 (Frist von sechs
Monaten und Abs 2), § 15 Abs 1 Z 1, 2, 4, 5 und Abs 2 bis 5, §§ 16 bis 23, § 24 (der Höchstbetrag 2 200 Euro ist
nur zitiert) und §§ 25, 26.

Gelesen (Gesamtfassung vom 20. Dezember 2026) und ohne Einfluss auf die modellierten Stellen: § 26 (frühere Bewilligungen gelten als
Berechtigung), § 26a (Bezeichnungen), § 27 und § 27a (Inkrafttreten 24. Juni 2014, Novelle LGBl. Nr. 136/2016 zu §§ 12, 19, 25), § 28
(Außerkrafttreten des Gesetzes von 2000).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 15 Steiermärkisches Tanzschulgesetz 2014 (§§ 9, 14, 24 zitiert) | `stmk_ausschluss_grenze`, `stmk_ausschluss_lesart`, `getilgt_nie_ausschluss`, `stmk_berechtigung_grenze`, `stmk_fortbetrieb_grenze`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tanzschulen.Gemeinsam

namespace AustrianLawLean.StmkTanzG.Bewilligung

/-- Eine Verurteilung nach § 5 Abs 1 Z 1. Alle Felder sind Tatsachen aus den Eingaben und haben keine Voreinstellung. Vorsatz und Rechtskraft nennt der Wortlaut nicht; ob sie
verlangt sind, ist eine Lesart (Eingabe von `ausschlussNachZ1`). -/
structure Verurteilung where
  /-- Die Verurteilung ist getilgt (`true`) oder nicht getilgt (`false`) (§ 5 Abs 1 Z 1). -/
  getilgt : Bool
  /-- Die verhängte Strafe. -/
  strafe : Strafe
  /-- Die Tat wurde mit Vorsatz begangen. -/
  vorsaetzlich : Bool
  /-- Die Verurteilung ist rechtskräftig. -/
  rechtskraeftig : Bool
  deriving Repr

/-- § 5 Abs 1 Z 1: Tanzunterricht darf nicht erteilt werden, wenn die Verurteilung nicht getilgt ist und die Strafe über drei Monate Freiheit oder über 180 Tagessätze Geld liegt.
Eingaben sind zwei Lesarten (ohne Voreinstellung): Ist Vorsatz verlangt, und ist Rechtskraft verlangt (`Gemeinsam.merkmal`)? Das sind zwei getrennte Fragen; der Wortlaut nennt beides nicht. Liegt das Merkmal vor, ist es in jeder Lesart
erfüllt; fehlt es, entscheidet die Lesart. `some (.nein)` heißt nur ‚nicht nach Z 1 ausgeschlossen‘ (Z 2 und Z 3 sind nicht modelliert). `none`: eine Strafe, die es nicht geben kann. -/
def ausschlussNachZ1 (verlangtVorsatz verlangtRechtskraft : Wertung) (v : Verurteilung) : Option Wertung :=
  (strafeUebersteigt v.strafe).map fun u =>
    Wertung.und (Wertung.ofBool (!v.getilgt && u))
      (Wertung.und (merkmal verlangtVorsatz v.vorsaetzlich) (merkmal verlangtRechtskraft v.rechtskraeftig))

/-- Eine Verurteilung mit der angegebenen Freiheitsstrafe, vorsätzlich, rechtskräftig, nicht getilgt. -/
def freiheitsFall (monate tage : Nat) : Verurteilung :=
  { getilgt := false, strafe := .freiheit monate tage, vorsaetzlich := true, rechtskraeftig := true }

/-- Eine Verurteilung mit der angegebenen Geldstrafe, vorsätzlich, rechtskräftig, nicht getilgt. -/
def geldFall (tagessaetze : Nat) : Verurteilung :=
  { getilgt := false, strafe := .geld tagessaetze, vorsaetzlich := true, rechtskraeftig := true }

/-- Grenzen von § 5 Abs 1 Z 1 auf beiden Seiten (bei vorsätzlicher, rechtskräftiger, nicht getilgter Verurteilung, also in jeder Lesart): Genau drei Monate und genau 180 Tagessätze schließen nicht aus, drei Monate und
ein Tag und 181 Tagessätze schon; 28 überzählige Tage sind keine mögliche Eingabe (`none`). -/
theorem stmk_ausschluss_grenze :
    ausschlussNachZ1 .offen .offen (freiheitsFall 3 0) = some .nein ∧ ausschlussNachZ1 .offen .offen (freiheitsFall 3 1) = some .ja ∧
    ausschlussNachZ1 .offen .offen (freiheitsFall 4 0) = some .ja ∧ ausschlussNachZ1 .offen .offen (geldFall 180) = some .nein ∧
    ausschlussNachZ1 .offen .offen (geldFall 181) = some .ja ∧ ausschlussNachZ1 .offen .offen (freiheitsFall 3 28) = none := by decide

/-- Die Lesarten zu Vorsatz und Rechtskraft (vier Monate Freiheitsstrafe, nicht getilgt, Tat fahrlässig, rechtskräftig): Ist Vorsatz verlangt, schließt es nicht aus (`nein`); ist es
nicht verlangt, schließt es aus (`ja`); bei offener Lesart bleibt es `offen`. Ist die Tat vorsätzlich, aber nicht rechtskräftig, gilt dasselbe für die Rechtskraft. -/
theorem stmk_ausschluss_lesart :
    ausschlussNachZ1 .ja .offen { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := false, rechtskraeftig := true } = some .nein ∧
    ausschlussNachZ1 .nein .offen { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := false, rechtskraeftig := true } = some .ja ∧
    ausschlussNachZ1 .offen .offen { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := false, rechtskraeftig := true } = some .offen ∧
    ausschlussNachZ1 .offen .ja { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := true, rechtskraeftig := false } = some .nein ∧
    ausschlussNachZ1 .offen .nein { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := true, rechtskraeftig := false } = some .ja := by
  decide

/-- Befund (allgemein): Eine getilgte Verurteilung schließt nach Z 1 nie aus, bei jeder Strafe und jeder Lesart. -/
theorem getilgt_nie_ausschluss (a b : Wertung) (v : Verurteilung) (h : v.getilgt = true) :
    ausschlussNachZ1 a b v ≠ some .ja ∧ ausschlussNachZ1 a b v ≠ some .offen := by
  unfold ausschlussNachZ1
  cases strafeUebersteigt v.strafe <;> simp [h, Wertung.und, Wertung.ofBool]

/-- § 7 Abs 2: Wurde die Erteilung binnen vier Monaten nach Erhalt der vollständigen Anzeige untersagt? Eingaben: Erhalt, heutiger Tag und Tag der Untersagung (`none`: keine). -/
def untersagungInFrist (erhalt heute : Datum) (untersagtAm : Option Datum) : Option Wertung :=
  untersagtBinnenMonaten 4 erhalt heute untersagtAm

/-- § 7 Abs 1 und 2: Berechtigung nach vollständiger Anzeige. Ohne Untersagung berechtigt die vollständige Anzeige (`ja`); ohne vollständige Anzeige sagt Abs 1 nichts (`offen`).
Was eine Untersagung bewirkt, sagt der Text nicht, auch nicht für die binnen der Frist ergangene; jede Untersagung ergibt deshalb `offen`, nie `nein`. -/
def berechtigtNachAbs1 (vollstaendig : Bool) (untersagtAm : Option Datum) : Wertung :=
  match untersagtAm with
  | some _ => .offen
  | none => if vollstaendig then .ja else .offen

/-- Berechtigung (Erhalt Montag, 1. 3. 2027; vier Monate bis Donnerstag, 1. 7.): ohne Untersagung bei vollständiger Anzeige `ja`; ohne vollständige Anzeige `offen`. Eine Untersagung am 1. 7. ist
binnen der Frist, am 2. 7. und nach fünf Monaten nicht (`untersagungInFrist`); die Berechtigung bleibt in jedem dieser Fälle `offen`. -/
theorem stmk_berechtigung_grenze :
    berechtigtNachAbs1 true none = .ja ∧ berechtigtNachAbs1 false none = .offen ∧
    untersagungInFrist ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 7, 1⟩) = some .ja ∧
    untersagungInFrist ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 7, 2⟩) = some .nein ∧
    untersagungInFrist ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 8, 1⟩) = some .nein ∧
    berechtigtNachAbs1 true (some ⟨2027, 7, 1⟩) = .offen ∧ berechtigtNachAbs1 true (some ⟨2027, 8, 1⟩) = .offen := by decide +kernel

/-- Befund (allgemein): Jede Untersagung, binnen der Frist oder nicht, ergibt `offen`, bei jeder Anzeige. -/
theorem jede_untersagung_offen (v : Bool) (d : Datum) : berechtigtNachAbs1 v (some d) = .offen := by
  rfl

/-- Grenzen von § 15 Abs 1 Z 3 (Alter über `Gemeinsam.fortfuehrungAlter`, Geburtstag 1. 3. 2003): Ein Enkel ist am Vortag des 24. Geburtstags im Alter (`ja`), am Geburtstag `offen`, danach nicht mehr (`nein`). -/
theorem stmk_fortbetrieb_grenze :
    fortfuehrungAlter .ja .enkel ⟨2003, 3, 1⟩ ⟨2027, 2, 28⟩ = some .ja ∧
    fortfuehrungAlter .ja .enkel ⟨2003, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    fortfuehrungAlter .ja .enkel ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein := by decide +kernel

end AustrianLawLean.StmkTanzG.Bewilligung
