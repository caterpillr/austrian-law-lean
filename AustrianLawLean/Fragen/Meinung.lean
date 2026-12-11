import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.Verhetzung
import AustrianLawLean.ABGB.Ehre
import AustrianLawLean.AngG.Entlassung
import AustrianLawLean.StGG.Meinung
import AustrianLawLean.StGG.Schranken
import AustrianLawLean.UWG.Geschaeftsgeheimnis

/-!
# Fragen: Meinungsfreiheit, Ehre, Kunst und Wissenschaft

Beispielfragen an die Module von AP 194 (Lauf A): `StGG/Meinung.lean`, `StGG/Schranken.lean`, `StGB/Ehre.lean`, `StGB/Verhetzung.lean`, `ABGB/Ehre.lean`, `AngG/Entlassung.lean`, `UWG/Geschaeftsgeheimnis.lean`, `EMRK/Missbrauch.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Meinung

/-! ## Den Chef öffentlich kritisieren -/

/-- **Frage:** Darf ich meinen Chef öffentlich kritisieren, und wann ist das ein Entlassungsgrund?
    **Antwort:** Offen, es hängt an den Umständen: Ein Entlassungsgrund nach § 27 Z 6 AngG (erhebliche Ehrverletzung gegen den Dienstgeber) besteht nicht, wenn die Äußerung berechtigte Kritik ist (RS0029646), wenn ihre Wahrheit oder hinreichende Gründe für sie erwiesen sind (Lesart des Modells, gefolgert aus der Beweislastregel RS0029754) oder wenn die Ehrverletzung nach den besonderen
    Umständen noch entschuldbar ist (RS0060938); jeder dieser Punkte, wenn er feststeht, schlägt die übrigen. Steht eine erhebliche Ehrverletzung fest und gibt es keinen dieser Gegengründe, ist die Entlassung berechtigt. Ist eine der Wertungen noch nicht entschieden, ist das Ergebnis `offen`, nicht „keine Entlassung“. -/
theorem frage_chef_kritisieren :
    AngG.Entlassung.pruefe .nein { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := .ja, berechtigteKritik := .nein,
                                   wahrheitOderGutglaube := .nein, entschuldbar := .nein } = .grundVorhanden ∧
    AngG.Entlassung.pruefe .nein { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := .ja, berechtigteKritik := .ja } = .keinGrund ∧
    AngG.Entlassung.pruefe .nein { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := .ja, wahrheitOderGutglaube := .ja } = .keinGrund ∧
    AngG.Entlassung.pruefe .nein { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := .ja, entschuldbar := .ja } = .keinGrund ∧
    AngG.Entlassung.pruefe .nein { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := .ja } = .offen := by
  decide

/-! ## Eine Äußerung im Internet -/

/-- **Frage:** Ich habe im Netz behauptet, ein Unternehmer betrüge seine Kunden, kann es aber nicht beweisen. Mache ich mich strafbar, wenn jeder den Beitrag sehen kann?
    **Antwort:** Ja, wenn der Tatbestand der üblen Nachrede feststeht, weder die Wahrheit noch hinreichende Gründe bewiesen sind und die Äußerung einer breiten Öffentlichkeit zugänglich ist: Dann gilt der Rahmen des § 111 Abs 2 StGB (bis zu zwölf Monate oder bis zu 720 Tagessätze). Bei erwiesener Wahrheit bin ich nicht zu bestrafen. Hinreichende
    Gründe entlasten nach Abs 3 Satz 2 nur im Fall des Abs 1 (nicht bei breiter Öffentlichkeit); ist offen, ob die breite Öffentlichkeit erreicht ist, ist auch das Ergebnis `offen`. Ob die Äußerung eine Tatsachenbehauptung ist, ist eine Wertung, bei der die Rechtsprechung schwankt (siehe die Spannung in `StGB.Ehre`). -/
theorem frage_ueble_nachrede_im_netz :
    let s : StGB.Ehre.UebleNachrede :=
      { vorwurf := .ja, geeignet := .ja, wahrnehmbarFuerDritten := true, tatsachenbehauptung := .ja, werturteilTatbildlich := .nein,
        breiteOeffentlichkeit := .ja, beruftSich := true, beweisAusgeschlossen := .nein, wahrheitErwiesen := .nein, hinreichendeGruende := .nein,
        rechtAusgeuebt := .nein }
    s.beurteile = .strafbar StGB.Ehre.rahmen111Abs2 ∧
    { s with wahrheitErwiesen := .ja }.beurteile = .nichtStrafbar .wahrheitsbeweis ∧
    { s with hinreichendeGruende := .ja }.beurteile = .strafbar StGB.Ehre.rahmen111Abs2 ∧
    { s with breiteOeffentlichkeit := .offen, hinreichendeGruende := .ja }.beurteile = .offen ∧
    StGB.Ehre.rahmen111Abs2.geldstrafeZulaessig 720 = true ∧ StGB.Ehre.rahmen111Abs2.geldstrafeZulaessig 721 = false := by
  decide

/-! ## Beschimpfung, Verhetzung oder zulässige Kritik -/

/-- **Frage:** Ich habe einen Bekannten vor zwei anderen Leuten beschimpft. Ist das Beleidigung? Und ab wie vielen Zuhörern?
    **Antwort:** Nein, wenn die Handlung nicht öffentlich ist und nur zwei Dritte sie wahrnehmen konnten: „Vor mehreren Leuten“ im Sinn des § 115 Abs 1 StGB verlangt nach der Rechtsprechung mehr als zwei Personen, also ab drei. Bei drei Zuhörern ist der Tatbestand erfüllt (Rahmen: bis zu drei Monate oder bis zu 180 Tagessätze). Ist die Öffentlichkeit offen,
    bleibt das Ergebnis `offen`. Wer sich nur in allgemein begreiflicher Entrüstung zu der Beschimpfung hinreißen ließ, ist nach Abs 3 nicht zu bestrafen. -/
theorem frage_beschimpfung_zwei_zuhoerer :
    let b : StGB.Ehre.Beleidigung :=
      { beschimpftOderVerspottet := .ja, oeffentlich := .nein, wahrnehmendeDritte := 2, strengerBedroht := .nein, entschuldigtEntruestung := .nein }
    b.beurteile = .keinTatbestand ∧
    { b with wahrnehmendeDritte := 3 }.beurteile = .strafbar StGB.Ehre.rahmen115 ∧
    { b with oeffentlich := .offen }.beurteile = .offen ∧
    { b with wahrnehmendeDritte := 3, entschuldigtEntruestung := .ja }.beurteile = .nichtStrafbar .entruestung := by
  decide

/-- **Frage:** Ich habe öffentlich zu Hass gegen Menschen aufgestachelt, weil sie einer bestimmten Religion angehören. Ist das Verhetzung?
    **Antwort:** Ja, wenn die Tat öffentlich und für viele Menschen zugänglich geschieht, sich ausdrücklich gegen die Gruppe wegen ihrer Zugehörigkeit richtet und aus der Handlung (Aufstacheln zu Hass, mehr als bloße abfällige Herabsetzung) besteht: dann ist § 283 Abs 1 Z 1 StGB erfüllt (bis zu zwei Jahre; bei breiter Öffentlichkeit Abs 2, bis zu drei Jahre).
    Ist ein Merkmal offen, bleibt das Ergebnis `offen`. Richtet sich die Äußerung gegen eine Gruppe nach einem Merkmal außerhalb des Katalogs (zum Beispiel gegen einen Dienstgeber als solchen), fehlt der Tatbestand. -/
theorem frage_verhetzung :
    StGB.Verhetzung.Verhetzung.beurteile StGB.Verhetzung.Verhetzung.beispielZ1 = .strafbar StGB.Verhetzung.rahmenAbs1 ∧
    StGB.Verhetzung.Verhetzung.beurteile { StGB.Verhetzung.Verhetzung.beispielZ1 with breiteOeffentlichkeit := .ja } = .strafbar StGB.Verhetzung.rahmenAbs2 ∧
    StGB.Verhetzung.Verhetzung.beurteile { StGB.Verhetzung.Verhetzung.beispielZ1 with handlung := .offen } = .offen ∧
    StGB.Verhetzung.Verhetzung.beurteile { StGB.Verhetzung.Verhetzung.beispielZ1 with merkmal := .anderes } = .keinTatbestand := by
  decide

/-! ## Kunst, die beleidigt -/

/-- **Frage:** Ist ein Kunstwerk geschützt, auch wenn es jemanden beleidigt? Darf der Staat es verbieten?
    **Antwort:** Offen, es hängt an einer Abwägung: Art 17a StGG hat keinen Gesetzesvorbehalt; als Schranke gilt nur der Schutz eines anderen Rechtsguts (etwa der Ehre), und ein Eingriff muss darauf abzielen, dieses Rechtsgut zu schützen, und verhältnismäßig sein. Ein gezielter Eingriff gegen die Kunst als solche ist
    verletzt, auch ohne Abwägung (B1218/86 und G97/88 im Modell). Ein Eingriff durch Anwendung eines allgemeinen Gesetzes, bei dem die Behörde die Kunstfreiheit nicht abgewogen hat, ist verletzt. Wurde abgewogen und steht die Verhältnismäßigkeit nicht fest, ist das Ergebnis `offen`, nicht „zulässig“. -/
theorem frage_kunst_beleidigt :
    let s : StGG.Meinung.ImmanentSachverhalt :=
      { schutzbereich := .ja, eingriff := true, art := .allgemeinesGesetz, abwaegungDurchgefuehrt := true,
        gesetzlicheGrundlage := .ja, schutzAnderesRechtsgut := .ja, verhaeltnismaessig := .offen }
    StGG.Meinung.art17a s = .offen .verhaeltnismaessigkeit ∧
    StGG.Meinung.art17a { s with verhaeltnismaessig := .ja } = .gerechtfertigt ∧
    StGG.Meinung.art17a { s with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    StGG.Meinung.art17a { s with art := .gezielt } = .verletzt .gezielterEingriff ∧
    StGG.Meinung.art17a { s with abwaegungDurchgefuehrt := false } = .verletzt .keineAbwaegung := by
  decide

/-! ## Zensur und Geschäftsgeheimnis -/

/-- **Frage:** Darf eine Behörde eine Zeitung vor dem Druck kontrollieren oder eine Bewilligung verlangen? Und was gilt für Strafen nach der Veröffentlichung?
    **Antwort:** Nein: Art 13 Satz 2 und 3 StGG verbietet die Zensur und die Konzession für die Presse ohne jede Abwägung; auch eine sonst gerechtfertigte Vorkontrolle bleibt verboten. Eine Strafe oder ein Schadenersatz nach der Veröffentlichung ist keine Zensur und wird an der Eingriffsprüfung des Art 13 Satz 1 gemessen. Ist offen, ob eine Vorkontrolle
    vorliegt, ist das Ergebnis `offen`, nie „zulässig“. -/
theorem frage_zensur :
    StGG.Meinung.pressePruefe StGG.Meinung.vorzensur = .verboten .zensur ∧
    StGG.Meinung.gesamt (StGG.Meinung.pressePruefe StGG.Meinung.vorzensur) .gerechtfertigt = .verbotenOhneAbwaegung .zensur ∧
    StGG.Meinung.pressePruefe StGG.Meinung.nachtraeglich = .nichtErfasst ∧
    StGG.Meinung.pressePruefe { StGG.Meinung.nachtraeglich with vorKontrolle := .offen } = .offen := by
  decide

/-- **Frage:** Darf ich ein internes Geschäftsgeheimnis meines Arbeitgebers öffentlich machen, um einen Missstand aufzudecken?
    **Antwort:** Offen, es hängt an einer Ausnahme: Nach § 26d Abs 3 Z 2 UWG ist die Offenlegung rechtmäßig, wenn sie zur Ausübung der Meinungsäußerungs- und Informationsfreiheit erfolgt (lit a) oder wenn sie der Aufdeckung einer rechtswidrigen Handlung in Verbindung mit einem beruflichen Fehlverhalten oder einer illegalen Tätigkeit im Zusammenhang mit dem Geschäftsgeheimnis dient und die Absicht besteht, das allgemeine öffentliche Interesse zu schützen (lit b). Steht eine Ausnahme
    fest, ist die Offenlegung rechtmäßig, auch bei einem Verstoß gegen die Vertraulichkeit. Fehlt die Absicht, trägt die Aufdeckung allein nicht; ist die Meinungsfreiheit offen, ist das Ergebnis `offen`, nie „rechtswidrig“. -/
theorem frage_geschaeftsgeheimnis_aufdecken :
    UWG.Geschaeftsgeheimnis.Offenlegung.beurteile UWG.Geschaeftsgeheimnis.Offenlegung.vollstaendig = .rechtswidrig ∧
    UWG.Geschaeftsgeheimnis.Offenlegung.beurteile { UWG.Geschaeftsgeheimnis.Offenlegung.vollstaendig with aufdeckung := .ja, absichtOeffentlichesInteresse := .ja } =
      .rechtmaessig .aufdeckung ∧
    UWG.Geschaeftsgeheimnis.Offenlegung.beurteile { UWG.Geschaeftsgeheimnis.Offenlegung.vollstaendig with aufdeckung := .ja, absichtOeffentlichesInteresse := .nein } =
      .rechtswidrig ∧
    UWG.Geschaeftsgeheimnis.Offenlegung.beurteile { UWG.Geschaeftsgeheimnis.Offenlegung.vollstaendig with meinungsfreiheit := .offen } = .offen := by
  decide

end AustrianLawLean.Fragen.Meinung
