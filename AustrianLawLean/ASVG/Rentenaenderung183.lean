import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Neufeststellung und Abfindung der Versehrtenrente (§§ 183, 184 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 183 (`NOR12093673`), § 184 (`NOR12093674`), § 209 (`NOR12093703`).

Zitate:
* **§ 183 ASVG:**
  * § 183 Abs 1 Satz 1: „Bei einer wesentlichen Änderung der Verhältnisse, die für die Feststellung einer Rente maßgebend waren, hat der Träger der Unfallversicherung auf Antrag oder von Amts wegen die Rente neu festzustellen.“
  * § 183 Abs 1 Satz 2: „Als wesentlich gilt eine Änderung der Verhältnisse nur, wenn durch sie die Minderung der Erwerbsfähigkeit des Versehrten durch mehr als drei Monate um mindestens 10 vH geändert wird, durch die Änderung ein Rentenanspruch entsteht oder wegfällt (§§ 203, 210 Abs. 1) oder die Schwerversehrtheit entsteht oder wegfällt (§ 205 Abs. 4).“
  * § 183 Abs 2 Satz 1: „Sind zwei Jahre nach Eintritt des Versicherungsfalles abgelaufen oder ist innerhalb dieser Frist die Dauerrente (§ 209) festgestellt worden, so kann die Rente immer nur in Zeiträumen von mindestens einem Jahr nach der letzten Feststellung neu festgestellt werden.“
  * § 183 Abs 2 Satz 2: „Diese Frist gilt nicht, wenn in der Zwischenzeit eine Heilbehandlung abgeschlossen oder eine vorübergehende Verschlimmerung der Folgen des Arbeitsunfalles oder der Berufskrankheit wieder behoben wurde.“
* **§ 209 ASVG:**
  * § 209 Abs 1 Satz 2: „Spätestens mit Ablauf des zweijährigen Zeitraumes ist die Versehrtenrente als Dauerrente festzustellen; diese Feststellung setzt eine Änderung der Verhältnisse (§ 183 Abs. 1) nicht voraus und ist an die Grundlagen für die Berechnung der vorläufigen Rente nicht gebunden.“
* **§ 184 ASVG:**
  * § 184 Abs 1: „Versehrtenrenten von nicht mehr als 25 v. H. der Vollrente (§ 205 Abs. 2 Z. 1) können mit Zustimmung des Versehrten durch Gewährung eines dem Werte der Rente entsprechenden Kapitals abgefunden werden.“
  * § 184 Abs 2 Satz 1: „Auf Antrag des Anspruchsberechtigten kann der Träger der Unfallversicherung auch eine Versehrtenrente von mehr als 25 v. H. der Vollrente ganz oder teilweise mit dem dem Werte der Rente oder des Rententeiles entsprechenden Kapital abfinden, wenn die zweckmäßige Verwendung des Abfindungsbetrages gesichert ist.“
  * § 184 Abs 2 Satz 2: „Vor der Entscheidung über den Antrag ist der zuständige Träger der Sozialhilfe anzuhören.“
  * § 184 Abs 3 Satz 1: „Der Anspruch auf Rente besteht trotz der Abfindung, solange die Folgen des Arbeitsunfalles oder der Berufskrankheit nachträglich eine wesentliche Verschlimmerung (§ 183 Abs. 1 zweiter Satz) erfahren.“
  * § 184 Abs 3 Satz 2: „Die neuzubemessende Rente wird um den Betrag gekürzt, der dem Grad der der abgefundenen Rente zugrundegelegten Minderung der Erwerbsfähigkeit entspricht.“
  * § 184 Abs 4: „Durch die Abfindung werden Ansprüche auf Heilbehandlung und Berufsfürsorge, Ansprüche auf Versorgung mit Körperersatzstücken, orthopädischen Behelfen und anderen Hilfsmitteln sowie die Kinderzuschüsse und die Ansprüche der Hinterbliebenen nicht berührt.“
  * § 184 Abs 5 Satz 1: „Das Abfindungskapital ist nach versicherungsmathematischen Grundsätzen zu berechnen.“
  * § 184 Abs 5 Satz 2: „Das Nähere wird durch Verordnung des Bundesministeriums für soziale Verwaltung geregelt.“
  * § 184 Abs 5 Satz 3: „Die Verordnung bedarf der Zustimmung des Hauptausschusses des Nationalrates.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, OGH (Justiz): § 183 (44 Treffer, die ersten 10 gelesen), § 184 (1 Treffer, RS0009227, betrifft Regressansprüche eines ausländischen Versicherers, nicht verwendet). VwGH und VfGH nicht abgefragt.
* OGH **RS0084203** (10ObS183/91 u. a.): »In den Fällen, in denen durch die Änderung der Verhältnisse ein Rentenanspruch erst entsteht, muß der Grad der Minderung der Erwerbsfähigkeit des Versehrten durch mehr als drei Monate geändert werden.« Die Begründung erstreckt das auf den Wegfall und die Schwerversehrtheit (gleich OLG Wien 7Rs95/98m, RW0000707).
* OGH **RS0084336** (10ObS16/89 u. a.): »Bei der erstmaligen Feststellung der Dauerrente kann der Grad der Minderung der Erwerbsfähigkeit völlig neu bestimmt werden.«
* OGH **RS0084181** (10ObS239/89, 10ObS83/12x): Die materielle Rechtskraft kommt erst dem Bescheid über die Dauerrente zu.
* OGH **RS0084145** (9ObS20/87 u. a.): Wird die Dauerrente nicht fristgerecht festgestellt, tritt die vorläufige Rente in ihre Funktion, mit der Folge des § 183 Abs 2.
* OGH **RS0084222** (10ObS70/89, 10ObS149/02p): Der Jahreszeitraum beginnt mit Zustellung des Bescheids, Rechtskraft des Urteils oder Wirksamkeit des Vergleichs über die Dauerrente.
* OGH **RS0084218** (10ObS70/89): Der Bescheid darf innerhalb des Jahres erlassen werden, die Neufeststellung aber frühestens ein Jahr nach der letzten Feststellung wirksam werden.
* OGH **RS0084151** (9ObS13/87 u. a.): »Zum Vergleich dafür, ob eine wesentliche Änderung der Verhältnisse eingetreten ist, ist der Tatsachenkomplex heranzuziehen, der jener Entscheidung zugrunde lag, deren Rechtskraftwirkung bei unveränderten Verhältnissen einer Neufeststellung der Rente im Wege steht.«
* OGH **RS0084142** (9ObS13/87 u. a.): »Eine früher unrichtigen Einschätzung der Minderung der Erwerbsfähigkeit kann nicht im Wege des § 183 Abs 1 ASVG korrigiert werden.« (`asvg_falsche_einschaetzung_zaehlt_nicht`)
* OGH **RS0106725** (10ObS2147/96z u. a.): »Steht die Verschlimmerung des Zustandes in keinem ursächlichen Zusammenhang mit dem versicherungsrechtlich geschützten Unfallereignis, so handelt es sich um einen Nachschaden, der nicht zu einer Erhöhung der Unfallrente führen kann.« (`asvg_nachschaden_zaehlt_nicht`)
* OGH **RS0110119** (10ObS357/97s u. a.): »Nur eine nach dem für die Vorentscheidung maßgeblichen Zeitpunkt eingetretene wesentliche Änderung im Tatsächlichen durchbricht die Rechtskraft;«
* OGH **RS0109336** (10ObS443/97p u. a.): »§ 183 ASVG regelt die Neufeststellung der Versehrtenrente und stellt für diesen Bereich bezüglich der Entziehung eine Sonderbestimmung gegenüber § 99 ASVG dar (SSV-NF 6/71).«

## Spannungen

**Wortlautfragen:**
* ‚Durch mehr als drei Monate‘: Ob der erste Tag der geänderten Minderung mitzählt, sagt der Text nicht; am letzten Tag der Monatsfrist gibt das Modell ‚offen‘.
* Ob eine vorläufige Rente innerhalb der zwei Jahre ohne wesentliche Änderung geändert werden darf, ohne schon als Dauerrente festgestellt zu werden, sagt der Text nicht; ohne wesentliche Änderung gibt das Modell ‚offen‘.
* ‚Immer nur in Zeiträumen von mindestens einem Jahr‘: Am Jahrestag der letzten Feststellung (und am zweiten Jahrestag des Versicherungsfalles) lässt der Text offen, ob das Jahr schon voll ist; das Modell gibt dort ‚offen‘.

## Befunde

* Eine Dauerrente wird nur geändert, wenn die Änderung mehr als drei Monate anhält und mindestens 10 Prozentpunkte ausmacht oder einen Rentenanspruch oder die Schwerversehrtheit entstehen oder wegfallen lässt. Die erste Dauerrente kann ohne jede Änderung ganz neu bemessen werden. Nach zwei Jahren oder nach der Dauerrente geht es höchstens einmal im Jahr.
* Kleine Renten (bis 25 Prozent) können mit Zustimmung, größere auf Antrag und bei gesicherter Verwendung abgefunden werden; bei wesentlicher Verschlimmerung lebt der Anspruch gekürzt um den abgefundenen Teil wieder auf.

## Nicht modelliert

* @nicht-modelliert 10008147/p209/abs1/satz1: Wann die Versehrtenrente als vorläufige Rente zu gewähren ist (Entwicklung noch nicht absehbar); die Art der Feststellung ist Eingabe.
* @nicht-modelliert 10008147/p209/abs2: Gesamtvergütung statt vorläufiger Rente.
* @nicht-modelliert 10008147/p209/abs2/satz1: Gesamtvergütung in der Höhe des voraussichtlichen Rentenaufwandes (Ermessen und Prognose).
* @nicht-modelliert 10008147/p209/abs2/satz2: Rente auf Antrag nach Ablauf des abgefundenen Zeitraums.
* @nicht-modelliert 10008147/p184/abs5/satz1: Berechnung des Abfindungskapitals nach versicherungsmathematischen Grundsätzen, Näheres in einer Verordnung.
* @nicht-modelliert 10008147/p184/abs5/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10008147/p184/abs5/satz3: Zustimmung des Hauptausschusses zur Verordnung.
* Wann ein Rentenanspruch entsteht oder wegfällt (§§ 203, 210) und die Schwerversehrtheit (§ 205 Abs 4) sind Eingaben.
* Der Antrag oder das Vorgehen von Amts wegen ändert die Voraussetzungen nicht (§ 183 Abs 1 Satz 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 183, 184, 209 ASVG, OGH RS0084203, RS0084336, RS0084151, RS0084142, RS0106725 | `asvg_wesentlich_grenzen`, `asvg_jahresabstand`, `asvg_abfindung_klein`, `asvg_verschlimmerung_nach_abfindung`

namespace AustrianLawLean.ASVG.Rentenaenderung183

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG

/-- Angaben zum Vergleich mit dem Zustand, der der letzten Entscheidung zugrunde lag. -/
structure Aenderung where
  /-- Minderung der Erwerbsfähigkeit damals, in v. H. -/
  alt : Nat
  /-- Minderung der Erwerbsfähigkeit jetzt, in v. H. -/
  neu : Nat
  /-- Erster Tag der geänderten Minderung (bei Anspruchs- und Schwerversehrtenwechsel: der
      geänderten Verhältnisse). -/
  beginn : Datum
  /-- Letzter Tag, an dem die geänderte Minderung besteht (festgestellt oder prognostiziert). -/
  letzterTag : Datum
  /-- Haben sich die Verhältnisse tatsächlich geändert (nicht nur die Einschätzung)? RS0084142. -/
  tatsaechlich : Wertung := .offen
  /-- Ursächlich mit dem Versicherungsfall? RS0106725. -/
  ursaechlich : Wertung := .offen
  /-- Entsteht oder fällt durch die Änderung ein Rentenanspruch weg (§§ 203, 210 Abs 1)? -/
  anspruchswechsel : Wertung := .offen
  /-- Entsteht oder fällt die Schwerversehrtheit weg (§ 205 Abs 4)? -/
  schwerversehrtWechsel : Wertung := .offen

/-- Ändert sich die Minderung um mindestens 10 v. H.? -/
def zehnPunkte (a : Aenderung) : Bool :=
  decide (a.alt + 10 ≤ a.neu) || decide (a.neu + 10 ≤ a.alt)

/-- Hält die Änderung mehr als drei Monate an? Nach dem Tag, an dem die Monatsfrist ab `beginn`
    endet (`Versehrtenrente.dreiMonateNach`), ja; davor nein. Am Tag selbst offen: Zählt der erste
    Tag der geänderten Minderung mit, sind es schon mehr als drei Monate, zählt er wie ein
    Ereignistag nicht mit, noch nicht. -/
def dauerUeberDreiMonate (a : Aenderung) : Wertung :=
  if Datum.lt (Versehrtenrente.dreiMonateNach a.beginn) a.letzterTag then .ja
  else if a.letzterTag = Versehrtenrente.dreiMonateNach a.beginn then .offen
  else .nein

/-- § 183 Abs 1: Liegt eine wesentliche Änderung der Verhältnisse vor, sodass der Träger die Rente
    neu festzustellen hat? Gegenstück ist eine Dauerrente (siehe `neuBemessung`). Die Dauer von mehr
    als drei Monaten gilt in allen drei Fällen des zweiten Satzes: Der OGH (10ObS183/91, RS0084203)
    hat die Beschränkung auf die 10 Prozentpunkte ausdrücklich verworfen. Nur eine tatsächliche,
    mit dem Versicherungsfall zusammenhängende Änderung zählt. Vor dem 1. 1. 1992 keine Antwort.
    @key 10008147/p183/abs1/satz1
    @key 10008147/p183/abs1/satz2 -/
def wesentlich (stichtag : Datum) (a : Aenderung) : Wertung :=
  if Datum.lt stichtag ⟨1992, 1, 1⟩ then .offen
  else Wertung.und (Wertung.und a.tatsaechlich a.ursaechlich)
    (Wertung.und (dauerUeberDreiMonate a)
      (Wertung.oder (Wertung.ofBool (zehnPunkte a))
        (Wertung.oder a.anspruchswechsel a.schwerversehrtWechsel)))

/-- Beispiel: tatsächliche, ursächliche Änderung von `alt` auf `neu` ohne Anspruchs- und
    Schwerversehrtenwechsel. -/
def muster (alt neu : Nat) (letzter : Datum) : Aenderung :=
  { alt, neu, beginn := ⟨2026, 1, 15⟩, letzterTag := letzter, tatsaechlich := .ja, ursaechlich := .ja,
    anspruchswechsel := .nein, schwerversehrtWechsel := .nein }

theorem asvg_wesentlich_grenzen :
    wesentlich ⟨2026, 6, 1⟩ (muster 30 40 ⟨2026, 4, 16⟩) = .ja ∧
    wesentlich ⟨2026, 6, 1⟩ (muster 30 39 ⟨2026, 12, 31⟩) = .nein ∧
    wesentlich ⟨2026, 6, 1⟩ (muster 40 30 ⟨2026, 12, 31⟩) = .ja ∧
    wesentlich ⟨2026, 6, 1⟩ (muster 40 31 ⟨2026, 12, 31⟩) = .nein ∧
    wesentlich ⟨2026, 6, 1⟩ (muster 30 40 ⟨2026, 4, 15⟩) = .offen ∧
    wesentlich ⟨2026, 6, 1⟩ (muster 30 40 ⟨2026, 4, 14⟩) = .nein ∧
    wesentlich ⟨1991, 12, 31⟩ (muster 30 50 ⟨2026, 12, 31⟩) = .offen ∧
    wesentlich ⟨1992, 1, 1⟩ (muster 30 50 ⟨2026, 12, 31⟩) = .ja := by decide

/-- Eine Änderung unter 10 v. H. ist wesentlich, wenn sie einen Anspruch oder die
    Schwerversehrtheit entstehen oder wegfallen lässt und mehr als drei Monate anhält. -/
theorem asvg_wesentlich_ohne_zehn :
    wesentlich ⟨2026, 6, 1⟩ { muster 15 20 ⟨2026, 12, 31⟩ with anspruchswechsel := .ja } = .ja ∧
    wesentlich ⟨2026, 6, 1⟩ { muster 45 50 ⟨2026, 12, 31⟩ with schwerversehrtWechsel := .ja } = .ja ∧
    wesentlich ⟨2026, 6, 1⟩ { muster 15 20 ⟨2026, 12, 31⟩ with anspruchswechsel := .offen } = .offen ∧
    wesentlich ⟨2026, 6, 1⟩ { muster 15 20 ⟨2026, 2, 1⟩ with anspruchswechsel := .ja } = .nein ∧
    wesentlich ⟨2026, 6, 1⟩ { muster 45 50 ⟨2026, 2, 1⟩ with schwerversehrtWechsel := .ja } = .nein := by
  decide

theorem asvg_falsche_einschaetzung_zaehlt_nicht (d : Datum) (a : Aenderung)
    (h : a.tatsaechlich = .nein) (hd : Datum.lt d ⟨1992, 1, 1⟩ = false) : wesentlich d a = .nein := by
  simp [wesentlich, hd, h]
  cases a.ursaechlich <;> cases dauerUeberDreiMonate a <;> cases (Wertung.oder _ _) <;> rfl

theorem asvg_nachschaden_zaehlt_nicht (d : Datum) (a : Aenderung)
    (h : a.ursaechlich = .nein) (hd : Datum.lt d ⟨1992, 1, 1⟩ = false) : wesentlich d a = .nein := by
  simp [wesentlich, hd, h]
  cases a.tatsaechlich <;> cases dauerUeberDreiMonate a <;> cases (Wertung.oder _ _) <;> rfl

/-- Vergleich eines Tages mit dem Ablauf eines Jahreszeitraums ab `d`: davor nein, am Jahrestag offen,
    danach ja. -/
def nachJahrestag (d : Datum) (jahre : Nat) (tag : Datum) : Wertung :=
  if Datum.lt tag (Datum.plusJahre d jahre) then .nein
  else if tag = Datum.plusJahre d jahre then .offen
  else .ja

/-- Art der Feststellung einer Rente. -/
inductive Feststellung where
  | vorlaeufig
  | dauerrente
  deriving DecidableEq, Repr

/-- §§ 183 Abs 1, 209 Abs 1: Darf die Rente am `stichtag` neu bemessen werden? `letzte` ist die Art
    der bisherigen, `naechste` die der neuen Feststellung. Nach einer Dauerrente nur bei wesentlicher
    Änderung. Die erste Dauerrente nach einer vorläufigen Rente setzt innerhalb der zwei Jahre keine
    Änderung voraus. Wird nach Ablauf der zwei Jahre noch von einer vorläufigen Rente ausgegangen,
    steht diese der Dauerrente gleich (RS0084145). Ändert der Träger innerhalb der zwei Jahre nur die
    vorläufige Rente, genügt eine wesentliche Änderung; ob sie nötig ist, ist offen (Bindung erst an
    die Dauerrente, RS0084181). Am zweiten Jahrestag zählt nur, was in beiden Lagen gilt. Eine
    vorläufige Rente nach einer Dauerrente oder nach Ablauf der zwei Jahre gibt es nicht (`none`).
    Vor dem 1. 1. 1992 offen.
    @key 10008147/p209/abs1/satz2 -/
def neuBemessung (stichtag versFall : Datum) (letzte naechste : Feststellung) (a : Aenderung) :
    Option Wertung :=
  let nurSicher : Wertung := if wesentlich stichtag a = .ja then .ja else .offen
  match letzte, naechste with
  | .dauerrente, .vorlaeufig => none
  | .dauerrente, .dauerrente => some (wesentlich stichtag a)
  | .vorlaeufig, _ =>
    if Datum.lt stichtag ⟨1992, 1, 1⟩ then some .offen
    else match nachJahrestag versFall 2 stichtag, naechste with
      | .nein, .dauerrente => some .ja
      | .nein, .vorlaeufig => some nurSicher
      | .ja, .dauerrente => some (wesentlich stichtag a)
      | .ja, .vorlaeufig => none
      | .offen, _ => some nurSicher

theorem asvg_erste_dauerrente_ohne_aenderung :
    neuBemessung ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ .vorlaeufig .dauerrente
      { muster 30 30 ⟨2026, 12, 31⟩ with tatsaechlich := .nein } = some .ja ∧
    neuBemessung ⟨2026, 6, 1⟩ ⟨2020, 3, 1⟩ .dauerrente .dauerrente
      { muster 30 30 ⟨2026, 12, 31⟩ with tatsaechlich := .nein } = some .nein ∧
    neuBemessung ⟨2026, 6, 1⟩ ⟨2020, 3, 1⟩ .vorlaeufig .dauerrente (muster 30 30 ⟨2026, 12, 31⟩) = some .nein ∧
    neuBemessung ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ .vorlaeufig .vorlaeufig (muster 30 30 ⟨2026, 12, 31⟩) = some .offen ∧
    neuBemessung ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ .vorlaeufig .vorlaeufig (muster 30 40 ⟨2026, 12, 31⟩) = some .ja ∧
    neuBemessung ⟨2026, 3, 1⟩ ⟨2024, 3, 1⟩ .vorlaeufig .dauerrente (muster 30 30 ⟨2026, 12, 31⟩) = some .offen ∧
    neuBemessung ⟨2026, 3, 2⟩ ⟨2024, 3, 1⟩ .vorlaeufig .vorlaeufig (muster 30 40 ⟨2026, 12, 31⟩) = none ∧
    neuBemessung ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ .dauerrente .vorlaeufig (muster 30 40 ⟨2026, 12, 31⟩) = none ∧
    neuBemessung ⟨1991, 12, 31⟩ ⟨1990, 3, 1⟩ .vorlaeufig .dauerrente (muster 30 40 ⟨2026, 12, 31⟩) = some .offen ∧
    neuBemessung ⟨1992, 1, 1⟩ ⟨1990, 3, 1⟩ .vorlaeufig .dauerrente (muster 30 40 ⟨2026, 12, 31⟩) = some .ja := by
  decide

/-- § 183 Abs 2: Steht die Zeitschranke einer Neufeststellung am `tag` nicht entgegen? Sie greift,
    wenn zwei Jahre seit dem Versicherungsfall abgelaufen sind oder innerhalb dieser Frist die
    Dauerrente festgestellt wurde (bis zum `tag`); dann nur nach mindestens einem Jahr seit der letzten
    Feststellung. `letzte` ist der Tag, an dem die letzte Feststellung der Dauerrente zugestellt,
    rechtskräftig (Urteil) oder wirksam (Vergleich) wurde (RS0084222); `tag` der Tag, ab dem die neue
    Feststellung wirken soll. Der Bescheid darf früher ergehen (RS0084218).
    Eine bis zum `tag` festgestellte Dauerrente zählt nur, solange die zwei Jahre nicht ohnehin
    abgelaufen sind; dann liegt sie von selbst innerhalb der Frist.
    Sie greift nicht, wenn dazwischen eine Heilbehandlung abgeschlossen (`heilbehandlung`) oder eine
    vorübergehende Verschlimmerung wieder behoben wurde (`behoben`). Vor dem 1. 1. 1992 offen.
    @key 10008147/p183/abs2/satz1
    @key 10008147/p183/abs2/satz2 -/
def zeitschrankeFrei (versFall letzte tag : Datum) (dauerrente : Option Datum)
    (heilbehandlung behoben : Bool) : Wertung :=
  if Datum.lt tag ⟨1992, 1, 1⟩ then .offen
  else
    let dauerInFrist : Bool :=
      match dauerrente with
      | some d => Datum.le d tag
      | none => false
    let greift : Wertung := Wertung.oder (nachJahrestag versFall 2 tag) (Wertung.ofBool dauerInFrist)
    Wertung.oder (Wertung.ofBool (heilbehandlung || behoben))
      (Wertung.oder (Wertung.nicht greift) (nachJahrestag letzte 1 tag))

theorem asvg_jahresabstand :
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ none false false = .nein ∧
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ none false false = .offen ∧
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ none false false = .ja ∧
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ none true false = .ja ∧
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ none false true = .ja ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ none false false = .ja ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 1, 10⟩) false false = .nein ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ none false false = .offen ∧
    zeitschrankeFrei ⟨1980, 1, 1⟩ ⟨1990, 1, 1⟩ ⟨1991, 12, 31⟩ none false false = .offen := by decide

/-- Art der beantragten Abfindung. -/
inductive Ergebnis where
  /-- Die Abfindung kann gewährt werden (Ermessen). -/
  | kann
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 184 Abs 1 und 2: `renteVH` ist die Rente in v. H. der Vollrente. Bis 25: mit Zustimmung. Über 25:
    nur auf Antrag (ganz oder teilweise), wenn die zweckmäßige Verwendung gesichert ist. Vor dem
    1. 7. 1993 offen.
    @key 10008147/p184/abs1
    @key 10008147/p184/abs2/satz1 -/
def abfindung (stichtag : Datum) (renteVH : Nat) (zustimmung antrag : Bool)
    (verwendungGesichert : Wertung := .offen) : Ergebnis :=
  if Datum.lt stichtag ⟨1993, 7, 1⟩ then .offen
  else if renteVH ≤ 25 then (if zustimmung || antrag then .kann else .ausgeschlossen)
  else if antrag then
    match verwendungGesichert with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen
  else .ausgeschlossen

theorem asvg_abfindung_klein :
    abfindung ⟨2026, 1, 1⟩ 25 true false = .kann ∧
    abfindung ⟨2026, 1, 1⟩ 25 false false = .ausgeschlossen ∧
    abfindung ⟨2026, 1, 1⟩ 26 true false = .ausgeschlossen ∧
    abfindung ⟨2026, 1, 1⟩ 26 false true .ja = .kann ∧
    abfindung ⟨2026, 1, 1⟩ 26 false true .nein = .ausgeschlossen ∧
    abfindung ⟨2026, 1, 1⟩ 26 false true = .offen ∧
    abfindung ⟨1993, 6, 30⟩ 20 true false = .offen ∧
    abfindung ⟨1993, 7, 1⟩ 20 true false = .kann := by decide

/-- § 184 Abs 2 Satz 2: Vor der Entscheidung über den Antrag nach Abs 2 ist der zuständige Träger der
    Sozialhilfe zu hören.
    @key 10008147/p184/abs2/satz2 -/
def sozialhilfeAnzuhoeren (renteVH : Nat) (antrag : Bool) : Bool :=
  antrag && decide (25 < renteVH)

theorem asvg_anhoerung :
    sozialhilfeAnzuhoeren 26 true = true ∧ sozialhilfeAnzuhoeren 25 true = false ∧
    sozialhilfeAnzuhoeren 26 false = false := by decide

/-- Ergebnis nach § 184 Abs 3. `keinAnspruchAusAbs3` sagt nichts über einen nicht abgefundenen Teil
    der Rente. -/
inductive NachAbfindung where
  | rente (jahresCent : Nat)
  | keinAnspruchAusAbs3
  | offen
  deriving DecidableEq, Repr

/-- § 184 Abs 3: Jahresrente nach einer Abfindung. `bgl` Bemessungsgrundlage (Cent je Jahr),
    `neu` die nachträglich verschlimmerte Minderung, `abgefunden` der Grad der abgefundenen Rente,
    `verschlimmerung` die wesentliche Verschlimmerung im Sinne des § 183 Abs 1 zweiter Satz. Ohne
    Verschlimmerung gibt Abs 3 keinen Anspruch, bei offener ist das Ergebnis offen.
    @key 10008147/p184/abs3/satz1
    @key 10008147/p184/abs3/satz2 -/
def renteNachAbfindung (bgl neu abgefunden : Nat) (verschlimmerung : Wertung) : NachAbfindung :=
  match verschlimmerung with
  | .ja => .rente (Versehrtenrente.jahresrente bgl neu - Versehrtenrente.jahresrente bgl abgefunden)
  | .nein => .keinAnspruchAusAbs3
  | .offen => .offen

theorem asvg_verschlimmerung_nach_abfindung :
    renteNachAbfindung 3000000 40 20 .ja = .rente 400000 ∧
    renteNachAbfindung 3000000 40 20 .offen = .offen ∧
    renteNachAbfindung 3000000 40 20 .nein = .keinAnspruchAusAbs3 := by decide

/-- Nach einer Abfindung ist die Rente nie höher als ohne. -/
theorem asvg_abfindung_kuerzt (bgl neu abg r : Nat) (h : renteNachAbfindung bgl neu abg .ja = .rente r) :
    r ≤ Versehrtenrente.jahresrente bgl neu := by
  simp [renteNachAbfindung] at h
  omega

/-- Ansprüche, die § 184 Abs 4 nennt, und die Rente selbst. -/
inductive Anspruch where
  | heilbehandlung
  | berufsfuersorge
  | hilfsmittel
  | kinderzuschuss
  | hinterbliebene
  | versehrtenrente
  deriving DecidableEq, Repr

/-- § 184 Abs 4: Wird dieser Anspruch durch die Abfindung berührt? Für die genannten nein, für die
    Rente selbst regelt Abs 3 (`none`).
    @key 10008147/p184/abs4 -/
def beruehrt : Anspruch → Option Bool
  | .versehrtenrente => none
  | _ => some false

theorem asvg_abfindung_laesst_heilbehandlung :
    beruehrt .heilbehandlung = some false ∧ beruehrt .hilfsmittel = some false ∧
    beruehrt .hinterbliebene = some false ∧ beruehrt .versehrtenrente = none := by decide

/-- Grenzen der Zeitschranke: ab 1. 1. 1992; die Dauerrente zählt ab dem Tag ihrer Feststellung, eine
    erst spätere nicht. -/
theorem asvg_zeitschranke_grenzen :
    zeitschrankeFrei ⟨1991, 6, 1⟩ ⟨1991, 10, 1⟩ ⟨1992, 1, 1⟩ none false false = .ja ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩) false false = .nein ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 2⟩) false false = .offen ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 5, 1⟩ (some ⟨2027, 12, 1⟩) false false = .ja ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ (some ⟨2027, 1, 1⟩) false false = .ja ∧
    zeitschrankeFrei ⟨2025, 6, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 1⟩) false false = .nein := by
  decide

end AustrianLawLean.ASVG.Rentenaenderung183
