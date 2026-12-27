import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Darf die Polizei mich heimlich beobachten oder verdeckt ausfragen? (§ 54 Abs 1 bis 4a, §§ 54a, 54b SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 54 (`NOR40263021`) in Kraft ab 23. Juli 2024, § 54a (`NOR40093237`) in Kraft ab 1. Jänner 2008, § 54b (`NOR40202121`) in Kraft ab 25. Mai 2018.

* **Offen fragen ist die Regel:** Die Polizei muss sagen, dass sie amtlich fragt und dass Sie nicht antworten müssen.
* **Beobachten:** Erlaubt, um eine geplante Straftat zu verhindern oder wenn die Abwehr sonst gefährdet oder erheblich erschwert wäre.
* **Verdeckt fragen:** Nur unter dieser zweiten Voraussetzung, auch durch Vertrauenspersonen.
* **Wohnung:** Verdeckte Ermittler dürfen nur hinein, wenn der Inhaber einverstanden ist und nicht über ihre Zutrittsberechtigung getäuscht wurde.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 54, 54a und 54b SPG. Zu §§ 54a und 54b gab es keine Treffer.

* **VwGH 2004/01/0086** (Dokumentnummer `JWR_2004010086_20060509X03`): Eine Observation ist »weder als Befehl mit unverzüglichem Befolgungsanspruch noch als Anwendung physischen Zwangs« zu beurteilen. Man bekämpft sie daher nicht als Zwangsmaßnahme.
* **VwGH 2004/01/0086** (Dokumentnummer `JWR_2004010086_20060509X04`): Das Gesetz »unterscheidet nicht zwischen kurz- und längerfristigen Observationen«.
* **VfGH G223/2016** (Dokumentnummer `JFR_20171129_16G00223_01`): Die ähnlichen Befugnisse des Verfassungsschutzes im früheren Staatsschutzgesetz hielten. Der VfGH fand »keine Bedenken gegen die Regelungen über verdeckte Ermittlung«. Über die Bestimmungen des SPG hat er dabei nicht entschieden.

## Befunde

* **Ein Mikrofon in Abwesenheit ist verboten** (`spg_aufzeichnen`): Was nicht öffentlich ist und in Abwesenheit eines Ermittlers gesagt wird, darf die Polizei nach diesem Gesetz nicht aufnehmen, auch nicht zur Abwehr eines Angriffs.
* **Der Trick mit dem Installateur** (`spg_verdeckt_wohnung`): Gibt sich ein Ermittler als jemand aus, der in die Wohnung darf, ist das Einverständnis wertlos.
* **Falsche Papiere nicht für Vertrauenspersonen** (`spg_legende`): Sie stehen nur der Polizei selbst und gefährdeten Zeugen offen.

## Auslegung

* **Freiwilligkeit:** § 54 Abs 1 betrifft Auskünfte nach dem SPG. Ob jemand als Zeuge aussagen muss, richtet sich nach der StPO oder dem AVG.
* **Observation nach der StPO:** Zur Aufklärung einer Straftat gelten eigene Regeln (`StPO/ObservationVerdeckteErmittlung`).
* **Geplante Straftat:** Beim Beobachten nennt § 54 Abs 2 Z 2 sie eigens, beim verdeckten Fragen nicht. Auch die Vorbereitung kann aber schon ein gefährlicher Angriff sein (§ 16 Abs 3, `SPG/GefaehrlicherAngriff`). Das Modell antwortet daher `offen`.
* **Zehn Jahre:** Der letzte Tag der Frist nach § 54b Abs 3 zählt noch mit.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p54/abs3a/satz1: Führung und Überwachung der Vertrauensperson.
* @nicht-modelliert p54/abs3a/satz2: Dokumentation ihres Einsatzes.
* @nicht-modelliert p54/abs4/satz2: Das Fernmeldegeheimnis bleibt unberührt; siehe `SPG/Telekomauskunft`.
* @nicht-modelliert p54a/abs2/satz2: Einsatzauftrag des Innenministers.
* @nicht-modelliert p54a/abs2/satz4: Belehrung vor der Ausstattung mit falschen Papieren.
* @nicht-modelliert p54a/abs3/satz3: Einsatzauftrag und Dokumentation bei Observationen.
* @nicht-modelliert p54b/abs1/satz1: Wer in der Evidenz der Vertrauenspersonen steht.
* @nicht-modelliert p54b/abs1/satz2: Besondere Kategorien von Daten in dieser Evidenz.
* @nicht-modelliert p54b/abs2/satz3: Anzeigepflichten nach der StPO bleiben unberührt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 54a, 54b SPG; VwGH 2004/01/0086; VfGH G223/2016 | `spg_auskunft_hinweis`, `spg_observation`, `spg_verdeckt`, `spg_verdeckt_wohnung`, `spg_aufzeichnen`, `spg_legende`, `spg_legende_einziehen`, `spg_vertrauensperson_auskunft`, `spg_vertrauensperson_loeschen`

namespace AustrianLawLean.SPG.VerdeckteErmittlung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- § 54 Abs 1: Muss die Polizei sagen, dass sie amtlich fragt und die Antwort freiwillig ist? `verdecktZulaessig`: Die Voraussetzungen des Abs 3 liegen vor.
    * @key p54/abs1/satz1
    * @key p54/abs1/satz2 -/
def mussHinweisen (ausFrueherenKontaktenKlar verdecktZulaessig : Wertung) : Wertung := nicht (oder ausFrueherenKontaktenKlar verdecktZulaessig)

/-- Was abgewehrt oder verhindert werden soll. -/
inductive Ziel where
  /-- Eine geplante Straftat gegen Leben, Gesundheit, Sittlichkeit, Freiheit, Vermögen oder Umwelt. `bestimmterMensch`: Ein bestimmter Mensch plant sie. `vorbereitung`: Sie ist noch in Vorbereitung. -/
  | geplanteStraftat (bestimmterMensch vorbereitung : Wertung)
  | gefaehrlicherAngriff
  /-- `betraechtlicheStrafe`: Es sind Handlungen zu erwarten, die mit beträchtlicher Strafe bedroht sind. -/
  | kriminelleVerbindung (betraechtlicheStrafe : Wertung)
  | anderes
  deriving DecidableEq, Repr

/-- § 54 Abs 2: Darf die Polizei jemanden beobachten? `sonstGefaehrdet`: Ohne das wäre die Abwehr gefährdet oder erheblich erschwert.
    * @key p54/abs2/satz1
    * @key p54/abs2/z2
    * @key p54/abs2/z3 -/
def darfBeobachten (sonstGefaehrdet : Wertung) : Ziel → Wertung
  | .geplanteStraftat m v => und m v
  | .gefaehrlicherAngriff | .kriminelleVerbindung _ => sonstGefaehrdet
  | .anderes => nein

/-- § 54 Abs 2a: Darf sie dabei einen Peilsender verwenden? `sonstErschwert`: Die Observation wäre sonst aussichtslos oder erheblich erschwert.
    * @key p54/abs2a -/
def darfPeilen (sonstGefaehrdet sonstErschwert : Wertung) (z : Ziel) : Wertung := und (darfBeobachten sonstGefaehrdet z) sonstErschwert

/-- § 54 Abs 3 Satz 1 und Abs 4a Satz 1: Darf sie verdeckt fragen, selbst oder durch eine Vertrauensperson? Eine erst geplante Straftat nennt Abs 3 nicht; ob sie schon ein gefährlicher Angriff ist (§ 16 Abs 3), lässt das Modell offen.
    * @key p54/abs3/satz1
    * @key p54/abs4a/satz1 -/
def darfVerdecktFragen (sonstGefaehrdet : Wertung) : Ziel → Wertung
  | .gefaehrlicherAngriff => sonstGefaehrdet
  | .kriminelleVerbindung b => und b sonstGefaehrdet
  | .geplanteStraftat .. => und offen sonstGefaehrdet
  | .anderes => nein

/-- § 54 Abs 3 Satz 2: Darf ein verdeckter Ermittler in die Wohnung? `getaeuscht`: Das Einverständnis kam durch Täuschung über eine Zutrittsberechtigung zustande.
    * @key p54/abs3/satz2 -/
def darfInWohnung (einverstaendnis getaeuscht : Wertung) : Wertung := und einverstaendnis (nicht getaeuscht)

/-- Was aufgenommen wird. -/
inductive Aufnahme where
  /-- Äußerungen. `anwesend`: Ein Ermittler ist dabei. -/
  | ton (oeffentlich anwesend : Wertung)
  /-- Verhalten. `wahrnehmbar`: Es geschieht im Wahrnehmungsbereich eines Ermittlers. -/
  | bild (oeffentlich wahrnehmbar : Wertung)
  deriving DecidableEq, Repr

/-- § 54 Abs 4 Satz 3: Ist die Aufnahme ihrer Art nach zulässig?
    * @key p54/abs4/satz3
    * @key p54/abs4/z1
    * @key p54/abs4/z2 -/
def Aufnahme.artZulaessig : Aufnahme → Wertung
  | .ton o a => oder o a
  | .bild o w => oder o w

/-- § 54 Abs 4 und 4a: Darf die Polizei aufzeichnen? Verdeckt nur, wenn die Abwehr sonst gefährdet oder erheblich erschwert wäre.
    * @key p54/abs4/satz1
    * @key p54/abs4a/satz2 -/
def Aufnahme.darf (a : Aufnahme) (verdeckt : Bool) (sonstGefaehrdet verhaeltnismaessig : Wertung) (z : Ziel) : Wertung :=
  und (und a.artZulaessig verhaeltnismaessig) (darfVerdecktFragen (if verdeckt then sonstGefaehrdet else ja) z)

/-- Wofür falsche Papiere gebraucht werden. -/
inductive Legende where
  /-- Vorbeugender Schutz eines Menschen, der Auskunft über Straftaten geben kann, und seiner Angehörigen (§ 22 Abs 1 Z 5). -/
  | zeugenschutz
  | verdeckteErmittlungDurchPolizei
  | verdeckteErmittlungDurchVertrauensperson
  /-- Vorbereitung und Unterstützung einer Observation oder verdeckten Ermittlung, zum Beispiel für ein gemietetes Auto. -/
  | vorbereitung
  | andere
  deriving DecidableEq, Repr

/-- § 54a Abs 1 und 3, § 54 Abs 3a Satz 3: Müssen die Ämter auf Verlangen des Innenministers Papiere mit falscher Identität ausstellen?
    * @key p54/abs3a/satz3
    * @key p54a/abs1
    * @key p54a/abs3/satz1 -/
def Legende.zulaessig : Legende → Bool
  | .zeugenschutz | .verdeckteErmittlungDurchPolizei | .vorbereitung => true
  | .verdeckteErmittlungDurchVertrauensperson | .andere => false

/-- § 54a Abs 2 Satz 1, Abs 3 Satz 2: Darf das Papier so verwendet werden? `erforderlich`: für den Zweck erforderlich. `sachmittel`: Die Polizei beschafft oder verwaltet damit Sachmittel.
    * @key p54a/abs2/satz1
    * @key p54a/abs3/satz2 -/
def Legende.darfVerwenden (l : Legende) (erforderlich : Wertung) (sachmittel : Bool) : Wertung :=
  match l with
  | .vorbereitung => ofBool sachmittel
  | _ => und (ofBool l.zulaessig) erforderlich

/-- § 54a Abs 2 Satz 3: Muss das Papier eingezogen werden? Beim Zeugenschutz zählt der vom Innenminister festgelegte Zeitraum der Gefährdung.
    * @key p54a/abs2/satz3 -/
def Legende.einziehen (l : Legende) (missbraucht nichtMehrBenoetigt zeitraumVorbei : Bool) : Bool :=
  missbraucht || match l with
    | .zeugenschutz => zeitraumVorbei
    | _ => nichtMehrBenoetigt

/-- § 54b Abs 2: Darf der Innenminister aus der Evidenz der Vertrauenspersonen Auskunft geben? `zurAbwehrOderZumSchutz`: Die Behörde braucht die Daten zur Abwehr gefährlicher Angriffe oder krimineller Verbindungen oder zum Schutz der Vertrauensperson.
    * @key p54b/abs2/satz1
    * @key p54b/abs2/satz2 -/
def evidenzAuskunft (anSicherheitsbehoerde : Bool) (zurAbwehrOderZumSchutz : Wertung) : Wertung := und (ofBool anSicherheitsbehoerde) zurAbwehrOderZumSchutz

/-- § 54b Abs 3: Sind die Daten an diesem Tag zu löschen?
    * @key p54b/abs3 -/
def evidenzLoeschen (letzteInformation tag : Datum) : Bool := lt (plusJahre letzteInformation 10) tag

/-- Der Hinweis entfällt nur, wenn ohnehin alles klar ist oder verdeckt gefragt werden darf. -/
theorem spg_auskunft_hinweis :
    mussHinweisen nein nein = ja ∧ mussHinweisen ja nein = nein ∧ mussHinweisen nein ja = nein ∧ mussHinweisen offen nein = offen := by
  decide

/-- Beobachten und Peilsender. -/
theorem spg_observation :
    darfBeobachten nein (.geplanteStraftat ja ja) = ja ∧ darfBeobachten ja (.geplanteStraftat nein ja) = nein ∧ darfBeobachten ja (.geplanteStraftat ja nein) = nein ∧
    darfBeobachten ja .gefaehrlicherAngriff = ja ∧ darfBeobachten nein .gefaehrlicherAngriff = nein ∧ darfBeobachten ja (.kriminelleVerbindung nein) = ja ∧ darfBeobachten ja .anderes = nein ∧
    darfPeilen ja ja .gefaehrlicherAngriff = ja ∧ darfPeilen ja nein .gefaehrlicherAngriff = nein ∧ darfPeilen nein ja .gefaehrlicherAngriff = nein := by
  decide

/-- Verdeckt fragen ist enger als beobachten: Bei einer kriminellen Verbindung müssen schwere Taten zu erwarten sein. -/
theorem spg_verdeckt :
    darfVerdecktFragen ja .gefaehrlicherAngriff = ja ∧ darfVerdecktFragen nein .gefaehrlicherAngriff = nein ∧ darfVerdecktFragen ja (.kriminelleVerbindung ja) = ja ∧
    darfVerdecktFragen ja (.kriminelleVerbindung nein) = nein ∧ darfVerdecktFragen nein (.kriminelleVerbindung ja) = nein ∧ darfVerdecktFragen ja (.geplanteStraftat ja ja) = offen ∧ darfVerdecktFragen nein (.geplanteStraftat ja ja) = nein ∧ darfVerdecktFragen ja .anderes = nein := by
  decide

/-- Befund: In die Wohnung nur mit Einverständnis, das nicht erschlichen ist. -/
theorem spg_verdeckt_wohnung :
    darfInWohnung ja nein = ja ∧ darfInWohnung ja ja = nein ∧ darfInWohnung nein nein = nein ∧ darfInWohnung ja offen = offen := by
  decide

/-- Befund: Nichtöffentliches in Abwesenheit eines Ermittlers darf die Polizei weder als Ton noch als Bild aufzeichnen. -/
theorem spg_aufzeichnen :
    (Aufnahme.ton nein nein).darf true ja ja .gefaehrlicherAngriff = nein ∧ (Aufnahme.ton nein ja).darf true ja ja .gefaehrlicherAngriff = ja ∧ (Aufnahme.ton ja nein).darf true ja ja .gefaehrlicherAngriff = ja ∧
    (Aufnahme.bild nein nein).darf true ja ja .gefaehrlicherAngriff = nein ∧ (Aufnahme.bild ja nein).darf true ja ja .gefaehrlicherAngriff = ja ∧ (Aufnahme.bild nein ja).darf true ja ja .gefaehrlicherAngriff = ja ∧
    (Aufnahme.bild ja ja).darf true nein ja .gefaehrlicherAngriff = nein ∧ (Aufnahme.bild ja ja).darf false nein ja .gefaehrlicherAngriff = ja ∧ (Aufnahme.bild ja ja).darf false nein ja (.kriminelleVerbindung nein) = nein ∧
    (Aufnahme.bild ja ja).darf false nein nein .gefaehrlicherAngriff = nein := by
  decide

/-- Befund: Falsche Papiere bekommen Polizei und geschützte Zeugen, Vertrauenspersonen nicht. -/
theorem spg_legende :
    Legende.zeugenschutz.zulaessig = true ∧ Legende.verdeckteErmittlungDurchPolizei.zulaessig = true ∧ Legende.vorbereitung.zulaessig = true ∧ Legende.verdeckteErmittlungDurchVertrauensperson.zulaessig = false ∧
    Legende.andere.zulaessig = false ∧ Legende.zeugenschutz.darfVerwenden ja false = ja ∧ Legende.zeugenschutz.darfVerwenden nein false = nein ∧ Legende.verdeckteErmittlungDurchVertrauensperson.darfVerwenden ja true = nein ∧
    Legende.vorbereitung.darfVerwenden ja true = ja ∧ Legende.vorbereitung.darfVerwenden ja false = nein := by
  decide

/-- Bei Missbrauch sofort, sonst nach dem Einsatz oder nach dem festgelegten Zeitraum. -/
theorem spg_legende_einziehen :
    Legende.zeugenschutz.einziehen true false false = true ∧ Legende.zeugenschutz.einziehen false true false = false ∧ Legende.zeugenschutz.einziehen false false true = true ∧
    Legende.verdeckteErmittlungDurchPolizei.einziehen false true false = true ∧ Legende.verdeckteErmittlungDurchPolizei.einziehen false false true = false := by
  decide

/-- Aus der Evidenz der Vertrauenspersonen bekommen nur Sicherheitsbehörden Auskunft. -/
theorem spg_vertrauensperson_auskunft :
    evidenzAuskunft true ja = ja ∧ evidenzAuskunft true nein = nein ∧ evidenzAuskunft false ja = nein := by
  decide

/-- Spätestens zehn Jahre nach der letzten Information. -/
theorem spg_vertrauensperson_loeschen :
    evidenzLoeschen ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ = false ∧ evidenzLoeschen ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ = true := by
  decide +kernel

end AustrianLawLean.SPG.VerdeckteErmittlung
