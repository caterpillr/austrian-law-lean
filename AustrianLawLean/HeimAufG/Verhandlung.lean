import AustrianLawLean.AussStrG.Verhandlung
import AustrianLawLean.HeimAufG.Geltung

/-!
# Mündliche Verhandlung im Heim (§ 14 HeimAufG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer `20003231`): § 14 (`NOR40254166`), seit 14. Juli 2023. Vorfassungen: `NOR40116534` (1. Juli 2010 bis 13. Juli 2023, ohne Abs 4),
`NOR40050328` (2005 bis 30. Juni 2010: andere Ladungsliste, ohne die Sätze zur Öffentlichkeit).

Zitate:
* **§ 14 Abs 1 HeimAufG:** „Das Gericht hat zur mündlichen Verhandlung in der Einrichtung den Bewohner, seine Vertreter, seine Vertrauensperson, den Leiter der Einrichtung, die Person, die die Freiheitsbeschränkung angeordnet hat, sowie erforderlichenfalls auch den Arzt, der das Dokument im Sinn des § 5 Abs. 2 ausgestellt hat, und andere zur Verfügung stehende Auskunftspersonen zu laden.“
* **§ 14 Abs 2 HeimAufG:** „Der Leiter der Einrichtung hat dafür zu sorgen, dass der Bewohner an der Verhandlung teilnehmen kann. Das Gericht und alle in der Verhandlung anwesenden Personen haben darauf zu achten, dass die Verhandlung unter möglichster Schonung des Bewohners durchgeführt wird und von anderen Bewohnern tunlichst nicht wahrgenommen werden kann. Für die mündliche Verhandlung gilt § 19 AußStrG. Das Gericht kann die Öffentlichkeit auch ausschließen, wenn es das Interesse des Bewohners erfordert. Auf Verlangen des Bewohners oder seines Vertreters ist die Öffentlichkeit jedenfalls auszuschließen.“
* **§ 14 Abs 3 HeimAufG:** „Das Gericht hat der mündlichen Verhandlung einen nicht der Einrichtung angehörenden und von dieser unabhängigen Sachverständigen beizuziehen. Den Parteien ist Gelegenheit zu geben, Fragen an den Sachverständigen zu stellen.“
* **§ 14 Abs 4 HeimAufG:** „Das Gericht kann die mündliche Verhandlung unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung auch außerhalb der Einrichtung durchführen, auf diese Weise Beweise aufnehmen und sonst der Verhandlung beizuziehende Personen teilnehmen lassen, wenn die Gesundheit einer am Verfahren beteiligten Person durch ihre persönliche Teilnahme aufgrund einer allgemein vorherrschenden Krisensituation ernstlich gefährdet wäre und die Gefährdung nicht anders abgewendet werden kann. § 18 Abs. 2 AußStrG ist nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `HeimAufG §14` (Justiz, mit Text): 2 Treffer, beide zum Rekursverfahren (RS0123869, RS0123870), dort eingeordnet (Modul Rechtsmittel). VwGH und VfGH: je 0 Rechtssätze zum HeimAufG.

## Befunde

* **Wer geladen wird (`heimaufg_ladung_immer`):** fünf Personen immer, der ausstellende Arzt und andere Auskunftspersonen nur, wenn erforderlich.
* **Öffentlichkeit: das Verlangen geht vor (`heimaufg_oeffentlichkeit_verlangen_geht_vor`):** Verlangen der Bewohnerin, des Bewohners oder der Vertretung schließt aus, gleich was die übrigen Gründe sind.
* **Die Gerichtspflicht zum Sachverständigen ist zwingend; er darf der Einrichtung nicht angehören und muss unabhängig sein (`heimaufg_sachverstaendiger_aus_der_einrichtung_nie`).**
* **Videoverhandlung erst seit dem 14. Juli 2023 (`heimaufg_video_vor_2023_ohne_antwort`).** Vorher gibt das Modell keine Antwort: Sondergesetze (etwa aus 2020) sind hier nicht erfasst.

**Annahmen und Lesarten:** „erforderlichenfalls“ wird auf den Arzt und auf die anderen Auskunftspersonen bezogen. Die Gründe des § 19 AußStrG sind Wertungen des Gerichts; steht einer von Amts wegen oder auf Antrag fest, ist auszuschließen. Besteht die Möglichkeit des Ausschlusses nach Satz 4, ist er ein Ermessen (‚kann‘).

## Nicht modelliert

* @nicht-modelliert 20003231/p14/abs2/satz1: Sorgepflicht der Leitung ohne genannte Rechtsfolge
* @nicht-modelliert 20003231/p14/abs2/satz2: Verhaltensgebot der möglichsten Schonung ohne genannte Rechtsfolge
* @nicht-modelliert 20003231/p14/abs3/satz2: Verfahrensrecht der Parteien, Fragen zu stellen, ohne Voraussetzung; zur Wiederholung im Rekursverfahren siehe das Modul Rechtsmittel

Die Fassung vor dem 1. Juli 2010 (andere Ladungsliste, ohne die Sätze zur Öffentlichkeit) wird nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 HeimAufG (Ladung, Öffentlichkeit, Sachverständiger, Videoverhandlung) | `heimaufg_ladung_immer`, `heimaufg_oeffentlichkeit_verlangen_geht_vor`, `heimaufg_sachverstaendiger_aus_der_einrichtung_nie`, `heimaufg_video_vor_2023_ohne_antwort`

namespace AustrianLawLean.HeimAufG.Verhandlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HeimAufG.Geltung (ab2010 ab2023)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Ladung (§ 14 Abs 1) -/

/-- Wer zur Verhandlung kommen kann. -/
inductive Person where
  /-- Die Bewohnerin oder der Bewohner. -/
  | bewohner
  /-- Die Vertreter. -/
  | vertreter
  /-- Die Vertrauensperson. -/
  | vertrauensperson
  /-- Die Leitung der Einrichtung. -/
  | leiter
  /-- Wer die Beschränkung angeordnet hat. -/
  | anordnende
  /-- Der Arzt, der das Dokument nach § 5 Abs 2 ausgestellt hat. -/
  | arzt
  /-- Eine andere zur Verfügung stehende Auskunftsperson. -/
  | auskunftsperson
  /-- Sonst jemand. -/
  | sonst
  deriving DecidableEq, Repr

/-- Ob zu laden ist. -/
inductive Ladung where
  /-- Zu laden. -/
  | zuLaden
  /-- Nicht erforderlich. -/
  | nichtErforderlich
  /-- Von der Bestimmung nicht genannt. -/
  | nichtGenannt
  /-- Die Erforderlichkeit ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1:** Ist zur Verhandlung am Tag `tag` zu laden? Vor dem 1. Juli 2010 `none`. „erforderlichenfalls“ steuert Arzt und Auskunftspersonen.
    * @key 20003231/p14/abs1 -/
def laden (tag : Datum) (wer : Person) (erforderlich : Wertung) : Option Ladung :=
  if ab2010 tag = false then none else
  some (match wer with
    | .bewohner => .zuLaden
    | .vertreter => .zuLaden
    | .vertrauensperson => .zuLaden
    | .leiter => .zuLaden
    | .anordnende => .zuLaden
    | .sonst => .nichtGenannt
    | _ => match erforderlich with
      | .ja => .zuLaden
      | .nein => .nichtErforderlich
      | .offen => .offen)

/-! ## Öffentlichkeit (§ 14 Abs 2 Satz 3 bis 5) -/

/-- Was für die Öffentlichkeit gilt. -/
inductive Oeffentlichkeit where
  /-- Auszuschließen. -/
  | auszuschliessen
  /-- Das Gericht darf ausschließen. -/
  | darfAusgeschlossenWerden
  /-- Darf ausgeschlossen werden; ob zwingend, ist offen. -/
  | darfOderMuss
  /-- Die Verhandlung ist öffentlich. -/
  | oeffentlich
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 14 Abs 2 Satz 3 bis 5:** Öffentlichkeit der Verhandlung am Tag `tag`: zuerst das Verlangen der Bewohnerin, des Bewohners oder der Vertretung, dann die Gründe nach § 19 Abs 2 und 3 AußStrG (`amtswegig`, `aufAntrag` sind deren Ergebnis), dann das Interesse (‚kann‘). Vor dem 1. Juli 2010 `none`.
    * @key 20003231/p14/abs2/satz3
    * @key 20003231/p14/abs2/satz4
    * @key 20003231/p14/abs2/satz5 -/
def oeffentlichkeit (tag : Datum) (verlangen : Bool) (amtswegig aufAntrag : Ausgang) (interesseDesBewohners : Wertung) : Option Oeffentlichkeit :=
  if ab2010 tag = false then none else
  some (if verlangen = true ∨ amtswegig = .besteht ∨ aufAntrag = .besteht then .auszuschliessen
    else if amtswegig = .offen ∨ aufAntrag = .offen then
      match interesseDesBewohners with
      | .ja => .darfOderMuss
      | _ => .offen
    else match interesseDesBewohners with
      | .ja => .darfAusgeschlossenWerden
      | .nein => .oeffentlich
      | .offen => .offen)

/-! ## Sachverständiger (§ 14 Abs 3) -/

/-- **§ 14 Abs 3 Satz 1:** Taugt die Person als Sachverständiger? Nicht, wenn sie der Einrichtung angehört; sonst nach der Unabhängigkeit.
    * @key 20003231/p14/abs3/satz1 -/
def sachverstaendigerTauglich (gehoertEinrichtungAn : Bool) (unabhaengig : Wertung) : Wertung :=
  if gehoertEinrichtungAn then .nein else unabhaengig

/-! ## Videoverhandlung (§ 14 Abs 4) -/

/-- Die Voraussetzungen der Videoverhandlung. -/
structure Video where
  /-- Geeignete technische Kommunikationsmittel zur Wort- und Bildübertragung. -/
  geeigneteMittel : Wertung
  /-- Allgemein vorherrschende Krisensituation. -/
  krisensituation : Wertung
  /-- Die Gesundheit einer beteiligten Person wäre durch persönliche Teilnahme ernstlich gefährdet. -/
  gesundheitErnstlichGefaehrdet : Wertung
  /-- Die Gefährdung kann nicht anders abgewendet werden. -/
  nichtAndersAbwendbar : Wertung

/-- **§ 14 Abs 4:** Darf das Gericht am Tag `tag` per Video außerhalb der Einrichtung verhandeln? Ab dem 14. Juli 2023; § 18 Abs 2 AußStrG gilt nicht, ein Widerspruch einer Partei hindert daher nicht. Vorher `none`.
    * @key 20003231/p14/abs4/satz1
    * @key 20003231/p14/abs4/satz2 -/
def videoVerhandlung (tag : Datum) (v : Video) : Option Ausgang :=
  if ab2023 tag = false then none else
  some (Ausgang.ausWertung (Wertung.und v.geeigneteMittel
    (Wertung.und v.krisensituation (Wertung.und v.gesundheitErnstlichGefaehrdet v.nichtAndersAbwendbar))))

/-! ## Sätze und Beispiele -/

/-- Fünf Personen werden unabhängig von der Erforderlichkeit geladen. -/
theorem heimaufg_ladung_immer (t : Datum) (h : ab2010 t = true) (w : Wertung) :
    laden t .bewohner w = some .zuLaden ∧ laden t .vertreter w = some .zuLaden ∧ laden t .vertrauensperson w = some .zuLaden ∧
    laden t .leiter w = some .zuLaden ∧ laden t .anordnende w = some .zuLaden := by
  simp [laden, h]

/-- Das Verlangen geht allen anderen Gründen vor. -/
theorem heimaufg_oeffentlichkeit_verlangen_geht_vor (t : Datum) (h : ab2010 t = true) (a b : Ausgang) (i : Wertung) :
    oeffentlichkeit t true a b i = some .auszuschliessen := by
  simp [oeffentlichkeit, h]

/-- Wer der Einrichtung angehört, ist als Sachverständiger ausgeschlossen. -/
theorem heimaufg_sachverstaendiger_aus_der_einrichtung_nie (w : Wertung) : sachverstaendigerTauglich true w = .nein := by
  simp [sachverstaendigerTauglich]

/-- Vor dem 14. Juli 2023 gibt das Modell zur Videoverhandlung keine Antwort. -/
theorem heimaufg_video_vor_2023_ohne_antwort (t : Datum) (h : ab2023 t = false) (v : Video) : videoVerhandlung t v = none := by
  simp [videoVerhandlung, h]

/-- Ladung: erforderlich, nicht erforderlich, offen, nicht genannt; vor dem 1. Juli 2010 keine Antwort. -/
theorem heimaufg_ladung_beispiele :
    laden ⟨2026, 2, 2⟩ .arzt .ja = some .zuLaden ∧ laden ⟨2026, 2, 2⟩ .arzt .nein = some .nichtErforderlich ∧
    laden ⟨2026, 2, 2⟩ .auskunftsperson .offen = some .offen ∧ laden ⟨2026, 2, 2⟩ .sonst .ja = some .nichtGenannt ∧
    laden ⟨2010, 6, 30⟩ .bewohner .ja = none ∧ laden ⟨2010, 7, 1⟩ .bewohner .ja = some .zuLaden := by decide

/-- Öffentlichkeit: alle Ausgänge, verbunden mit den Gründen des § 19 AußStrG. -/
theorem heimaufg_oeffentlichkeit_beispiele :
    oeffentlichkeit ⟨2026, 2, 2⟩ false .nichtGeregelt .nichtGeregelt .nein = some .oeffentlich ∧
    oeffentlichkeit ⟨2026, 2, 2⟩ false .besteht .nichtGeregelt .nein = some .auszuschliessen ∧
    oeffentlichkeit ⟨2026, 2, 2⟩ false .nichtGeregelt .besteht .nein = some .auszuschliessen ∧
    oeffentlichkeit ⟨2026, 2, 2⟩ false .nichtGeregelt .nichtGeregelt .ja = some .darfAusgeschlossenWerden ∧
    oeffentlichkeit ⟨2026, 2, 2⟩ false .offen .nichtGeregelt .ja = some .darfOderMuss ∧
    oeffentlichkeit ⟨2026, 2, 2⟩ false .nichtGeregelt .offen .nein = some .offen ∧
    oeffentlichkeit ⟨2026, 2, 2⟩ false .nichtGeregelt .nichtGeregelt .offen = some .offen ∧
    oeffentlichkeit ⟨2010, 6, 30⟩ true .besteht .besteht .ja = none := by decide

/-- § 19 AußStrG liefert die Eingaben der Öffentlichkeit: Ein Antrag mit berücksichtigungswürdigem Grund schließt aus. -/
theorem heimaufg_oeffentlichkeit_mit_ausstrg :
    ((AussStrG.Verhandlung.ausschlussAufAntrag ⟨2026, 2, 2⟩ true .ja).bind fun a =>
      oeffentlichkeit ⟨2026, 2, 2⟩ false .nichtGeregelt a .nein) = some .auszuschliessen := by decide

/-- Sachverständiger: angehörig nein, sonst nach der Unabhängigkeit. -/
theorem heimaufg_sachverstaendiger_beispiele :
    sachverstaendigerTauglich false .ja = .ja ∧ sachverstaendigerTauglich false .nein = .nein ∧
    sachverstaendigerTauglich false .offen = .offen ∧ sachverstaendigerTauglich true .ja = .nein := by decide

/-- Video: alle vier Voraussetzungen; jede fehlende oder offene ändert das Ergebnis. Grenztage 13. und 14. Juli 2023. -/
theorem heimaufg_video_beispiele :
    videoVerhandlung ⟨2026, 2, 2⟩ ⟨.ja, .ja, .ja, .ja⟩ = some .besteht ∧
    videoVerhandlung ⟨2026, 2, 2⟩ ⟨.nein, .ja, .ja, .ja⟩ = some .nichtGeregelt ∧
    videoVerhandlung ⟨2026, 2, 2⟩ ⟨.ja, .nein, .ja, .ja⟩ = some .nichtGeregelt ∧
    videoVerhandlung ⟨2026, 2, 2⟩ ⟨.ja, .ja, .nein, .ja⟩ = some .nichtGeregelt ∧
    videoVerhandlung ⟨2026, 2, 2⟩ ⟨.ja, .ja, .ja, .nein⟩ = some .nichtGeregelt ∧
    videoVerhandlung ⟨2026, 2, 2⟩ ⟨.ja, .ja, .ja, .offen⟩ = some .offen ∧
    videoVerhandlung ⟨2023, 7, 13⟩ ⟨.ja, .ja, .ja, .ja⟩ = none ∧ videoVerhandlung ⟨2023, 7, 14⟩ ⟨.ja, .ja, .ja, .ja⟩ = some .besteht := by decide

end AustrianLawLean.HeimAufG.Verhandlung
