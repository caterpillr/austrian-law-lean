import AustrianLawLean.AMG.Beschlagnahme
import AustrianLawLean.Grundlagen.Fristende

/-!
# Arzneimittel: Maßnahmen des Bundesamts bei Mängeln und Gefahr (§§ 77, 78, 78a, 78b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 77 (`NOR40148024`), § 78 (`NOR40256849`), § 78a (`NOR40256850`), § 78b
(`NOR40148035`).

Zitate:
* **§ 78 Abs 2:** Bei Gefahr im Verzug können Maßnahmen „1. auch ohne vorausgegangenes Verfahren oder 2. vor Erlassen eines Bescheides getroffen werden. Im Fall der Z 2 ist jedoch innerhalb von zwei
  Wochen vom Bundesamt für Sicherheit im Gesundheitswesen ein schriftlicher Bescheid zu erlassen, widrigenfalls die getroffene Maßnahme als aufgehoben gilt.“
* **§ 78a:** vorläufige Beschlagnahme, wenn der begründete Verdacht besteht, dass Arzneimittel oder Wirkstoffe „entgegen den Bestimmungen dieses Bundesgesetzes […] in Verkehr gebracht werden und 2. eine
  Gefährdung für das Leben oder die Gesundheit darstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "AMG §N"` und `"AMG 1983 §N"` (Justiz, VwGH, VfGH), nur Rechtssätze, keine Volltexte. Zu § 78b kein Treffer.

* VwGH 2013/10/0103 (ECLI:AT:VWGH:2014:2013100103.Y04): Die Beschlagnahme ist eine das Inverkehrbringen hindernde Maßnahme nach § 77.
* VwGH 2013/10/0137 (ECLI:AT:VWGH:2015:2013100137.X03): § 77 trägt keinen Auftrag zur Vernichtung von Arzneimitteln, die nicht nach § 78 Abs 3 für verfallen erklärt wurden (Fassung mit BGBl. I Nr. 110/2012, vor der heutigen).
* VwGH 2013/10/0137 (ECLI:AT:VWGH:2015:2013100137.X01): Für eine Maßnahme nach § 77 kommt es nicht darauf an, ob der Betroffene Hersteller oder verfügungsberechtigt ist.
* VwGH 2009/10/0217 (ECLI:AT:VWGH:2011:2009100217.X01): Zu den Maßnahmen nach § 77 zählt auch das Verbot des Inverkehrbringens.
* VwGH 2012/10/0146 (ECLI:AT:VWGH:2014:2012100146.X01): Bei einer Arzneispezialität, der die Zulassung verweigert wurde und die ohne Befugnis erzeugt und verkauft wird, besteht der begründete Verdacht einer Gesundheitsgefährdung
  (der Satz nennt § 78 Abs 3 für die vorläufige Beschlagnahme; heute steht diese in § 78a).
* VwGH 2008/10/0277 (ECLI:AT:VWGH:2010:2008100277.X04): Der Abgrenzungsbeirat muss im Verfahren nach § 77 nicht beigezogen werden.

## Spannungen

### § 78 Abs 2: Frist nur im Fall der Z 2

**Art:** Wortlaut. **Wortlaut:** „Im Fall der Z 2 ist jedoch innerhalb von zwei Wochen […] ein schriftlicher Bescheid zu erlassen“; Z 1 nennt Maßnahmen „ohne vorausgegangenes Verfahren“ ohne diese Frist. **Rechtsprechung:** keine gelesen.
**Modell:** Im Fall der Z 1 ist offen, ob die Maßnahme ohne Bescheid wegfällt.

## Annahmen

* **Zwei Wochen:** Der 14. Tag nach der Maßnahme ist der letzte Tag. Fällt er auf einen freien Tag, ist offen, ob die Höchstfrist auf den nächsten Werktag rückt. Ein Bescheid nach `heute` zählt noch nicht.

## Nicht modelliert

* @nicht-modelliert p78a/s1/satz2: zwangsweise Durchsetzung nach § 78b; siehe `zwangsweise`.
* @nicht-modelliert p77/t1/satz2: Anwendung des § 76b Abs 10 (Kosten) „gegebenenfalls“; in `AMG.Beschlagnahme.untersuchungskostenVorschreiben` modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77–78b AMG: Maßnahmen bei Mängeln und Gefahr, Bescheidfrist zwei Wochen, vorläufige Beschlagnahme durch das Bundesamt, Erzwingung | `amg_massnahme_zwei_wochen`, `amg_beschlagnahme_78a_braucht_beides`

namespace AustrianLawLean.AMG.Gefahrenmassnahmen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open Grundlagen.Wertung.Wertung

/-- § 77 Satz 1: Muss das Bundesamt das Inverkehrbringen hindern oder beschränken? Ein Verstoß, der bei der Kontrolle festgestellt oder sonst bekannt wird.
    * @key p77/t1/satz1 -/
def massnahmenPflichtBeiVerstoss (beiKontrolleFestgestellt sonstBekannt : Bool) : Bool := beiKontrolleFestgestellt || sonstBekannt

/-- § 78 Abs 1: Muss das Bundesamt Maßnahmen verfügen? Bei Tatsachen, die eine Gefährdung von Leben oder Gesundheit besorgen lassen.
    * @key p78/abs1 -/
def massnahmenPflichtBeiGefaehrdung (tatsachenBekannt besorgnisGefaehrdung : Wertung) : Wertung := Wertung.und tatsachenBekannt besorgnisGefaehrdung

/-- § 78 Abs 2: Darf das Bundesamt ohne Verfahren oder vor dem Bescheid handeln? Nur bei Gefahr im Verzug; sonst ist nach diesem Absatz nichts entschieden.
    * @key p78/abs2/satz1
    * @key p78/abs2/z1
    * @key p78/abs2/z2 -/
def ohneBescheidZulaessig (gefahrImVerzug : Wertung) : Wertung := Wertung.oder gefahrImVerzug .offen

/-- Die beiden Wege des § 78 Abs 2. -/
inductive Weg where
  /-- Z 1: ohne vorausgegangenes Verfahren. -/
  | ohneVerfahren
  /-- Z 2: vor Erlassen eines Bescheides. -/
  | vorBescheid
  deriving DecidableEq, Repr

/-- § 78 Abs 2 Schlussteil: Ist die ohne Bescheid getroffene Maßnahme am Tag `heute` noch wirksam? `bescheid`: Tag, an dem der schriftliche Bescheid erlassen (zugestellt) wurde.
    * @key p78/abs2/s1 -/
def massnahmeWirksam (w : Weg) (massnahme heute : Datum) (bescheid : Option Datum) : Wertung :=
  match w with
  | .ohneVerfahren => .offen
  | .vorBescheid =>
    if Datum.lt heute massnahme then .offen
    else
      let ende := Datum.ofTag (massnahme.toTag + 14)
      match bescheid with
      | some b => if Datum.lt b massnahme then .offen else rechtzeitigMitOderOhneVerschiebung ende (if Datum.lt heute b then heute else b)
      | none => rechtzeitigMitOderOhneVerschiebung ende heute

/-- § 78a: Muss das Bundesamt vorläufig beschlagnahmen? Beide Voraussetzungen als begründeter Verdacht: Verstoß beim Inverkehrbringen und Gefährdung.
    * @key p78a/t1/satz1
    * @key p78a/z1
    * @key p78a/z2 -/
def beschlagnahmePflicht78a (verdachtVerstoss verdachtGefaehrdung : Wertung) : Wertung := Wertung.und verdachtVerstoss verdachtGefaehrdung

/-- § 78a Satz 2: Für die Beschlagnahme durch das Bundesamt gelten die Regeln des § 76b und § 76c, also auch die vier Wochen.
    * @key p78a/s1/satz1 -/
def beschlagnahme78aAufrecht (d : AMG.Beschlagnahme.Delikt) (beschlagnahme heute : Datum) (bescheid : Option Datum) : Wertung :=
  AMG.Beschlagnahme.beschlagnahmeAufrecht d beschlagnahme heute bescheid

/-- Wer die Duldung verweigern kann (§ 78b). -/
inductive Verweigerer where
  | inhaber
  | bevollmaechtigter
  | andere
  deriving DecidableEq, Repr

/-- § 78b: Darf eine Überwachungs- oder Schutzmaßnahme erzwungen werden? Bei Weigerung des Inhabers oder seines Bevollmächtigten.
    * @key p78b/t1 -/
def zwangsweise (w : Verweigerer) (verweigert massnahmeVorgesehen : Bool) : Wertung :=
  match w with
  | .inhaber | .bevollmaechtigter => if verweigert && massnahmeVorgesehen then .ja else .offen
  | .andere => .offen

/-- Maßnahme am 1. März 2027 vor dem Bescheid: Der 15. März ist der letzte Tag, danach gilt sie als aufgehoben; ohne Verfahren (Z 1) ist offen. -/
theorem amg_massnahme_zwei_wochen :
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none = .ja ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none = .nein ∧
    massnahmeWirksam .vorBescheid ⟨2027, 2, 27⟩ ⟨2027, 3, 13⟩ none = .ja ∧
    massnahmeWirksam .vorBescheid ⟨2027, 2, 27⟩ ⟨2027, 3, 15⟩ none = .offen ∧
    massnahmeWirksam .vorBescheid ⟨2027, 2, 27⟩ ⟨2027, 3, 16⟩ none = .nein ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 12⟩) = .ja ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 16⟩) = .nein ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 4, 1⟩) = .ja ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none = .offen ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 2, 28⟩) = .offen ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ none = .ja ∧
    massnahmeWirksam .vorBescheid ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = .ja ∧
    massnahmeWirksam .ohneVerfahren ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none = .offen := by decide +kernel

/-- Die Beschlagnahme nach § 78a braucht Verstoß und Gefährdung; die vier Wochen des § 76b gelten. -/
theorem amg_beschlagnahme_78a_braucht_beides :
    beschlagnahmePflicht78a .ja .ja = .ja ∧ beschlagnahmePflicht78a .ja .nein = .nein ∧ beschlagnahmePflicht78a .nein .ja = .nein ∧
    beschlagnahme78aAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ none = .nein := by decide +kernel

/-- Weitere Fälle. -/
theorem amg_gefahrenmassnahmen_uebrige :
    massnahmenPflichtBeiVerstoss true false = true ∧ massnahmenPflichtBeiVerstoss false true = true ∧ massnahmenPflichtBeiVerstoss false false = false ∧
    massnahmenPflichtBeiGefaehrdung .ja .ja = .ja ∧ massnahmenPflichtBeiGefaehrdung .nein .ja = .nein ∧ massnahmenPflichtBeiGefaehrdung .ja .offen = .offen ∧
    ohneBescheidZulaessig .ja = .ja ∧ ohneBescheidZulaessig .nein = .offen ∧
    zwangsweise .inhaber true true = .ja ∧ zwangsweise .bevollmaechtigter true true = .ja ∧ zwangsweise .inhaber false true = .offen ∧
    zwangsweise .inhaber true false = .offen ∧ zwangsweise .andere true true = .offen := by decide

end AustrianLawLean.AMG.Gefahrenmassnahmen
