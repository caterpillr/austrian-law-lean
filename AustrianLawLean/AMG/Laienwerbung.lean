import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichtangaben der Laienwerbung (§ 52 Abs 2 bis 4 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 52 (`NOR40143540`).

* **Mindestangaben (§ 52 Abs 2):** „1. den Namen der Arzneispezialität und die wissenschaftlich übliche Bezeichnung des Wirkstoffes, sofern das Arzneimittel nur einen Wirkstoff enthält, 2. die für die
  sinnvolle Anwendung der Arzneispezialität unerlässlichen Informationen und 3. einen deutlich wahrnehmbaren Hinweis darauf, dass Arzneimittel neben Wirkungen auch unerwünschte Wirkungen
  hervorrufen können und daher die Gebrauchsinformation genau zu beachten oder der Rat eines Arztes oder Apothekers einzuholen ist. Erfolgt die Werbung über akustische oder audiovisuelle Medien, so
  muss dieser Hinweis akustisch deutlich wahrnehmbar sein.“
* **Traditionelle pflanzliche (Abs 3):** zusätzlich „den schriftlichen Hinweis …, dass es sich um eine traditionelle pflanzliche Arzneispezialität … ausschließlich auf Grund langjähriger Verwendung handelt“.
* **Erinnerungswerbung (Abs 4):** „muss nicht den Anforderungen des Abs. 2 entsprechen, wenn die Werbung ausschließlich aus dem Namen … besteht, es sei denn, es handelt sich um Werbung für
  Arzneispezialitäten, die der sportlichen Leistungssteigerung dienen. Der Hinweis gemäß Abs. 2 Z 3 ist aufzunehmen, sofern die Erinnerungswerbung über Plakate, Inserate oder akustische oder
  audiovisuelle Medien erfolgt.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu § 52: nur VwGH Ra 2021/09/0270 (ECLI:AT:VWGH:2022:RA2021090270.L01), Vorlage an den EuGH zur Preiswerbung (Ausgang siehe `AMG.Werbung`); zu den Pflichtangaben kein Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Name und Wirkstoff (Z 1):** „sofern das Arzneimittel nur einen Wirkstoff enthält“ bezieht sich auf die Bezeichnung des Wirkstoffs, nicht auf den Namen.
* **Abs 3 bei Erinnerungswerbung:** Abs 4 befreit nur von Abs 2; den Hinweis des Abs 3 verlangt das Modell auch dann, wenn die Werbung nur aus dem Namen besteht (der Wortlaut lässt ihn „zusätzlich“ gelten).
* **Werbecharakter (Abs 1):** siehe `AMG.Werbeinhalt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 52 Abs 2–4 AMG: Pflichtangaben und Erinnerungswerbung | `amg_erinnerungswerbung`, `amg_pflanzlicher_hinweis`

namespace AustrianLawLean.AMG.Laienwerbung

/-- Das Medium der Werbung. -/
inductive Medium where
  /-- Plakat oder Inserat. -/
  | plakatOderInserat
  /-- Akustisch oder audiovisuell (Radio, Fernsehen, Video). -/
  | akustischOderAudiovisuell
  /-- Ein anderes (etwa Werbeartikel). -/
  | sonstig
  deriving DecidableEq, Repr

/-- Was die Werbung enthält und was sie bewirbt. -/
structure Anzeige where
  medium : Medium
  /-- Die Werbung besteht ausschließlich aus dem Namen einer Arzneispezialität. -/
  nurName : Bool
  /-- Die Arzneispezialität dient der sportlichen Leistungssteigerung. -/
  leistungssteigerung : Bool
  /-- Registrierte traditionelle pflanzliche Arzneispezialität. -/
  traditionellPflanzlich : Bool
  /-- Sie enthält nur einen Wirkstoff. -/
  einWirkstoff : Bool
  /-- Der Name ist genannt. -/
  name : Bool
  /-- Die übliche Bezeichnung des Wirkstoffs ist genannt. -/
  wirkstoffbezeichnung : Bool
  /-- Die für die sinnvolle Anwendung unerlässlichen Informationen sind enthalten. -/
  anwendungsinformationen : Bool
  /-- Der Nebenwirkungshinweis ist deutlich wahrnehmbar (bei akustischen oder audiovisuellen Medien auch akustisch). -/
  nebenwirkungshinweis : Bool
  /-- Der schriftliche Hinweis auf die traditionelle Verwendung ist enthalten. -/
  traditionshinweis : Bool

/-- Eine fehlende Angabe. -/
inductive Fehlt where
  | name
  | wirkstoffbezeichnung
  | anwendungsinformationen
  | nebenwirkungshinweis
  | traditionshinweis
  deriving DecidableEq, Repr

/-- § 52 Abs 4 Satz 1: Greift die Befreiung für die Erinnerungswerbung?
    * @key p52/abs4/satz1 -/
def erinnerungBefreit (a : Anzeige) : Bool := a.nurName && !a.leistungssteigerung

/-- § 52 Abs 2 bis 4: Welche Pflichtangaben fehlen?
    * @key p52/abs2/satz1
    * @key p52/abs2/z1
    * @key p52/abs2/z2
    * @key p52/abs2/z3/satz1
    * @key p52/abs2/z3/satz2
    * @key p52/abs3
    * @key p52/abs4/satz2 -/
def fehlendeAngaben (a : Anzeige) : List Fehlt :=
  (if erinnerungBefreit a then
     (if (a.medium = .plakatOderInserat || a.medium = .akustischOderAudiovisuell) && !a.nebenwirkungshinweis then [.nebenwirkungshinweis] else [])
   else
     (if !a.name then [.name] else []) ++
     (if a.einWirkstoff && !a.wirkstoffbezeichnung then [.wirkstoffbezeichnung] else []) ++
     (if !a.anwendungsinformationen then [.anwendungsinformationen] else []) ++
     (if !a.nebenwirkungshinweis then [.nebenwirkungshinweis] else [])) ++
  (if a.traditionellPflanzlich && !a.traditionshinweis then [.traditionshinweis] else [])

/-- Eine Anzeige, die nur den Namen nennt (Muster für die Beispiele). -/
def nurNameMuster : Anzeige :=
  { medium := .sonstig, nurName := true, leistungssteigerung := false, traditionellPflanzlich := false, einWirkstoff := true, name := true, wirkstoffbezeichnung := false,
    anwendungsinformationen := false, nebenwirkungshinweis := false, traditionshinweis := false }

/-- Die reine Namenswerbung braucht keine weiteren Angaben, außer auf Plakaten, in Inseraten und in Radio oder Fernsehen den Nebenwirkungshinweis; für Mittel zur Leistungssteigerung gilt die
    Befreiung nicht. -/
theorem amg_erinnerungswerbung :
    fehlendeAngaben nurNameMuster = [] ∧
    fehlendeAngaben { nurNameMuster with medium := .plakatOderInserat } = [.nebenwirkungshinweis] ∧
    fehlendeAngaben { nurNameMuster with medium := .akustischOderAudiovisuell } = [.nebenwirkungshinweis] ∧
    fehlendeAngaben { nurNameMuster with medium := .akustischOderAudiovisuell, nebenwirkungshinweis := true } = [] ∧
    fehlendeAngaben { nurNameMuster with leistungssteigerung := true } = [.wirkstoffbezeichnung, .anwendungsinformationen, .nebenwirkungshinweis] ∧
    fehlendeAngaben { nurNameMuster with nurName := false, einWirkstoff := false, anwendungsinformationen := true, nebenwirkungshinweis := true } = [] ∧
    fehlendeAngaben { nurNameMuster with nurName := false, name := false, wirkstoffbezeichnung := true, anwendungsinformationen := true, nebenwirkungshinweis := true } = [.name] := by
  decide

/-- Der Traditionshinweis ist auch in der Namenswerbung nötig. -/
theorem amg_pflanzlicher_hinweis :
    fehlendeAngaben { nurNameMuster with traditionellPflanzlich := true } = [.traditionshinweis] ∧
    fehlendeAngaben { nurNameMuster with traditionellPflanzlich := true, traditionshinweis := true } = [] := by
  decide

end AustrianLawLean.AMG.Laienwerbung
