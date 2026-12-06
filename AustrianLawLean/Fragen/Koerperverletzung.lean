import AustrianLawLean.StGB.Koerperverletzung
import AustrianLawLean.StPO.Diversion

/-!
# Fragen: Körperverletzung

Beispielfragen an die Module von AP 93. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Koerperverletzung

/-! ## Wann eine Körperverletzung „schwer“ ist -/

open StGB.Koerperverletzung in
/-- **Frage:** Nach einer Rauferei musste ich 25 Tage lang einen Gips am Arm tragen; der Arzt sagt, der
    Bruch wäre schon nach 20 Tagen verheilt gewesen. Ist das eine schwere Körperverletzung?
    **Antwort:** Ja, nach § 84 Abs 1 StGB kommt es auf die Dauer der Gesundheitsschädigung an
    („länger als vierundzwanzig Tage“), und der OGH rechnet den Gips bis zur Abnahme mit
    (RS0092408). Bei 24 Tagen wäre es keine schwere Körperverletzung gewesen. -/
theorem gips_ist_schwer :
    folge (einfach .misshandlungsvorsatz 25) = .schwereKv ∧
    folge (einfach .misshandlungsvorsatz 24) = .keineSchwere := by
  decide

open StGB.Koerperverletzung in
/-- **Frage:** Ich habe jemanden mit dem Auto aus Unachtsamkeit leicht verletzt (20 Tage Krankenstand,
    leichte Fahrlässigkeit). Bin ich strafbar, wenn es mein Bruder war, und wenn es mein Vetter war?
    **Antwort:** Beim Bruder nein, beim Vetter ja: Nach § 88 Abs 2 Z 1 StGB ist der Täter bei nicht
    grober Fahrlässigkeit gegenüber dem Bruder (und den anderen dort Genannten) nicht zu bestrafen; der
    Vetter ist zwar Angehöriger nach § 72 StGB, aber in Z 1 nicht genannt, hier gilt § 88 Abs 1 (bis zu
    drei Monate Freiheitsstrafe oder 180 Tagessätze). -/
theorem bruder_straflos_vetter_strafbar :
    beurteile .ab2020 { einfach .leichteFahrlaessigkeit 20 with beziehung := .geschwister }
      = .norm .n88Abs2Straflos ∧
    beurteile .ab2020 { einfach .leichteFahrlaessigkeit 20 with beziehung := .sonstigerAngehoeriger }
      = .norm .n88Abs1 := by
  decide

/-! ## Strafdrohungen -/

open StGB.Koerperverletzung in
/-- **Frage:** Ich habe einem Zugbegleiter bei der Fahrscheinkontrolle ins Gesicht geschlagen, um ihn zu verletzen
    (Prellung nach drei Tagen). Ist die Strafdrohung höher als bei einem Schlag gegen
    einen Fremden auf der Straße?
    **Antwort:** Ja, nach § 83 Abs 3 Z 1 StGB droht bis zu zwei Jahre Freiheitsstrafe, nach § 83 Abs 1 bis
    zu einem Jahr. -/
theorem zugbegleiter_hoeher :
    (beurteile .ab2020 { einfach .verletzungsvorsatz 3 with verkehrsbetrieb := true }).strafdrohung
      = some (.freiheitsstrafeMonate 0 24) ∧
    (beurteile .ab2020 (einfach .verletzungsvorsatz 3)).strafdrohung = some (.freiheitsstrafeMonate 0 12) := by
  decide

open StGB.Koerperverletzung in
/-- **Frage:** Ich bin Pflegerin im Krankenhaus und werde von einem Patienten geschlagen. Gilt dafür seit
    2020 eine höhere Strafdrohung als davor?
    **Antwort:** Ja, seit 1. Jänner 2020 nennt § 83 Abs 3 Z 2 StGB auch Gesundheitsberufe (bis zu zwei
    Jahre); davor galt für diese Taten nur die Drohung des § 83 Abs 1 (bis zu einem Jahr). Für Taten
    vor 2020 kann nach § 61 StGB die alte Fassung gelten, wenn sie günstiger war. -/
theorem pflegerin_seit_2020 :
    (beurteile .bis2019 { einfach .verletzungsvorsatz 3 with gesundheitRettungFeuerwehr := true }).strafdrohung
      = some (.freiheitsstrafeMonate 0 12) ∧
    (beurteile .ab2020 { einfach .verletzungsvorsatz 3 with gesundheitRettungFeuerwehr := true }).strafdrohung
      = some (.freiheitsstrafeMonate 0 24) := by
  decide

open StGB.Koerperverletzung StGB.AllgemeinerTeil in
/-- **Frage:** Ich habe jemanden mit der Faust geschlagen, er ist unglücklich gestürzt und gestorben; ich
    wollte ihn nur misshandeln. Ist das ein Verbrechen?
    **Antwort:** Ja, nach § 86 Abs 1 StGB (Körperverletzung mit tödlichem Ausgang) drohen ein bis zehn
    Jahre Freiheitsstrafe, das ist ein Verbrechen. Wollte der Täter den anderen verletzen, wären es
    nach Abs 2 sogar bis zu fünfzehn Jahre. -/
theorem tod_nach_faustschlag :
    beurteile .ab2020 { einfach .misshandlungsvorsatz 3 with tod := true } = .norm .n86Abs1 ∧
    (Norm.n86Abs1).art = .verbrechen ∧
    (beurteile .ab2020 { einfach .verletzungsvorsatz 3 with tod := true }).strafdrohung
      = some (.freiheitsstrafeMonate 12 180) := by
  decide

/-! ## Diversion -/

open StGB.Koerperverletzung in
/-- **Frage:** Der Täter wollte dem Opfer absichtlich eine schwere Körperverletzung zufügen (§ 87 StGB),
    nicht vorbestraft, reuig. Kann die Staatsanwaltschaft das Verfahren durch Diversion erledigen?
    **Antwort:** Nein, die Strafdrohung (ein bis zehn Jahre) liegt über fünf Jahren Freiheitsstrafe, und
    nach § 198 Abs 2 Z 1 StPO ist Diversion dann ausgeschlossen. Bei einer schweren Körperverletzung mit
    Verletzungsvorsatz (§ 84 Abs 4, bis fünf Jahre) wäre sie im Modell geboten, wenn die Schuld nicht
    schwer ist. -/
theorem absicht_keine_diversion :
    StPO.Diversion.ergebnis
      { drohung := ((beurteile .ab2020 (einfach .absichtSchwereKv 30)).strafdrohung).getD .straflos }
      = .unzulaessig ∧
    StPO.Diversion.ergebnis
      { drohung := ((beurteile .ab2020 (einfach .verletzungsvorsatz 30)).strafdrohung).getD .straflos }
      = .diversionGeboten := by
  decide

end AustrianLawLean.Fragen.Koerperverletzung
