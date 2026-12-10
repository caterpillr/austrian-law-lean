import AustrianLawLean.StVO.HaltenParken
import AustrianLawLean.StVO.Kurzparkzone
import AustrianLawLean.StVO.Schutzweg
import AustrianLawLean.StVO.Strafen

/-!
# Fall 6.20: Kurzparkzone, Halten vor dem Schutzweg, Fußgängerin (fiktiver Fall)

**Dieser Fall ist erfunden.** Namen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und kein Urteil dazu. Er zeigt nur, wie die Module `StVO.Kurzparkzone`, `StVO.HaltenParken`, `StVO.Schutzweg` und `StVO.Strafen` an einem Sachverhalt zusammenspielen. Ein Praxisfall (mit Beträgen aus einem
Rechtssatz) ist nicht dabei: Keiner der gelesenen Rechtssätze nennt Beträge für diese Tatbestände.

## Sachverhalt

Am Freitag, 4. Dezember 2026, stellt Herr Pichler um 9:10 Uhr seinen Pkw in einer Kurzparkzone mit einer höchsten Parkzeit von 90 Minuten ab und stellt die Parkscheibe auf 9:15 Uhr. Um 11:00 Uhr fährt er weg. Gegen Mittag hält er mit demselben Pkw 3 m vor einem Schutzweg (ohne Lichtzeichen), um zwei
Minuten lang seine Beifahrerin aussteigen zu lassen. Auf der Weiterfahrt nähert sich Herr Pichler einem anderen Schutzweg: Frau Weiß steht am Gehsteig und tritt auf die Fahrbahn, um zu queren; Herr Pichler fährt mit 40 km/h weiter, sie muss zurückspringen.

**Annahmen des Falls** (sie stehen so in den Beispielen unten): Die Kurzparkzone ist an allen Einfahrts- und Ausfahrtsstellen mit den Zeichen nach § 52 Z 13d und 13e kundgemacht; sie ist nicht gebührenpflichtig und deshalb ist die Handlung **nicht** abgabenrechtlich strafbar (Wertung des Falls, § 99 Abs 6 lit d). Der Pkw ist mehrspurig. Die Parkscheibe ist gut lesbar angebracht. Der Schutzweg
ist nicht durch Lichtzeichen geregelt. Frau Weiß benützt den Schutzweg vorschriftsmäßig, **wird gefährdet und auch behindert** (Wertungen des Falls); das Anhalten war für Herrn Pichler nicht unmöglich (Annahme: Das Anhalten war nicht erzwungen); besonders gefährliche Verhältnisse oder besondere Rücksichtslosigkeit nach Abs 2 lit c liegen nicht vor, und keine Tat ist gerichtlich strafbar. Die Verstöße sind vom Verschulden getragen (Fahrlässigkeit genügt, nicht geprüft).

Hat Herr Pichler in der Kurzparkzone seine Pflichten erfüllt? Durfte er vor dem Schutzweg halten? Musste er vor Frau Weiß anhalten, und welcher Strafrahmen gilt für die Verstöße?

## Was der Fall zeigt

* **Die Kurzparkzone (`pichler_kurzparkzone`):** Die Parkscheibe ist auf 9:15 Uhr eingestellt, der nächsten Viertelstunde nach der Ankunft um 9:10 Uhr (§ 4 Abs 2 der Verordnung): richtig eingestellt. Die höchste Parkzeit endet um 10:45 Uhr (eingestellte Zeit plus 90 Minuten, **Lesart**: die Parkzeit läuft ab der eingestellten Zeit); er fährt um
  11:00 Uhr weg, also nach Ablauf: Die Pflicht ist wegen Überschreitung der Dauer verletzt. Nach dieser Lesart wäre bei Wegfahren um 10:45 Uhr (645 Minuten nach Mitternacht) die Dauer noch eingehalten (`pichler_dauer_grenze`); ob die Parkzeit schon ab der Ankunft (9:10 Uhr, dann bis 10:40 Uhr) läuft, sagt die Verordnung nicht, ist aber für den Fall ohne Wirkung: Wegfahren um 11:00 Uhr ist nach beiden Lesarten zu spät.
* **Der Strafrahmen für die Parkzeit (`pichler_strafrahmen_kurzparkzone`):** Die verletzte Pflicht (§ 25 Abs 3 und § 2 Abs 1 Z 2 der Kurzparkzonen-Überwachungsverordnung, einer Verordnung nach Abs 4) wird nach § 99 Abs 3 lit a bestraft: Rahmen bis 726 Euro, Ersatzfreiheitsstrafe bis zwei Wochen. Weil nach der Annahme des Falls keine abgabenrechtliche Strafbarkeit besteht (Wertung des Falls), greift § 99 Abs 6 lit d nicht. Wäre sie bejaht, läge keine Verwaltungsübertretung vor; wäre sie offen, bliebe das Ergebnis offen. Ein Rahmen ist nur das Ergebnis, wenn alle Ausschlüsse des Abs 6 ausdrücklich verneint sind (`Abs6.alleNein`: auch bloßer Sachschaden und Alkohol).
* **Halten vor dem Schutzweg (`pichler_halten`):** Zwei Minuten sind Halten (bis 10 Minuten, § 2 Abs 1 Z 27); 3 m vor dem Schutzweg ohne Lichtzeichen ist das Halten und Parken verboten (§ 24 Abs 1 lit c): Das Verbot gilt hier. Der Strafrahmen ist der des Abs 3 lit a, weil nach der Annahme des Falls keine besonders gefährlichen Verhältnisse vorliegen (`pichler_halten_strafrahmen`; wären sie bejaht, wäre es Abs 2 lit c). Das kurze Halten zum Aussteigen nimmt § 24 Abs 2a nur für das Halteverbot der lit e, Ladezonen und Taxistandplätze aus, nicht für lit c.
* **Die Fußgängerin (`pichler_schutzweg`):** Wer sich dem Schutzweg nähert, muss anhalten, wenn er Fußgänger, die den Schutzweg benützen wollen, am Überqueren hindert oder gefährdet. Hier sind Gefährdung und Behinderung bejaht: Pflicht zum Anhalten, kein Verzicht der Fußgängerin (sie springt zurück, kein klares Zeichen). Der Rahmen ist der des
  Abs 2c Z 1 (die Gefährdung geht der Behinderung vor): 72 bis 2 180 Euro, 24 Stunden bis sechs Wochen. Sind Gefährdung und Behinderung beide offen, bleibt das Ergebnis `offen` (nicht Abs 3 lit a).
* **Variante: Behinderung statt Gefährdung (`variante_behinderung`):** Hätte Herr Pichler Frau Weiß nur behindert (nicht gefährdet), wäre es Abs 2c Z 3 mit demselben Rahmen.

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: StVO § 9 (`NOR40128456`, siehe `StVO/Schutzweg`), §§ 23 und 24 (`NOR40245674`, `NOR40261448`, siehe `StVO/HaltenParken`), § 25 (`NOR40276969`, siehe `StVO/Kurzparkzone`), § 99 (`NOR40280099`, siehe `StVO/Strafen`); Kurzparkzonen-Überwachungsverordnung §§ 1 bis 4.

## Nicht modelliert

* Die Parkgebühr (Landesrecht), die Entfernung des Fahrzeugs (§ 89a), die Organstrafverfügung, die Strafbemessung (§ 19 VStG) und die Verjährung; ob das Zurückspringen eine tatsächliche Gefährdung war (Wertung des Falls), die zivilrechtliche Haftung (EKHG, ABGB).
* § 38 StVO (Lichtzeichen), die Fahrgeschwindigkeit als Verschuldensfrage (die Pflicht nach § 9 Abs 2 hängt nicht von der Geschwindigkeit ab, `StVO.Schutzweg`) und das Verschulden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.ParkenSchutzweg

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zone und der Vorgang des Herrn Pichler: 90 Minuten, Zeichen an allen Ein- und Ausfahrten; Ankunft 9:10 (550 Minuten nach Mitternacht), Parkscheibe 9:15 (555), Wegfahren 11:00 (660). -/
def zone : StVO.Kurzparkzone.Zone := { zeichenAnAllenEinUndAusfahrten := ja, hoechstdauerMin := 90 }

def vorgang : StVO.Kurzparkzone.Abstellvorgang :=
  { mehrspurig := true, gebuehrenpflichtigeZone := false, gebuehrFuerVorgang := false, nachweis := some .parkscheibe, nachweisEntsprichtZone := ja,
    gutLesbarUndEinschlaegig := ja, ankunftMin := 550, eingestelltMin := 555, entferntMin := 660 }

/-- Teil 1: Die Parkscheibe ist richtig eingestellt, die Dauer aber überschritten (660 > 555 + 90 = 645). -/
theorem pichler_kurzparkzone :
    StVO.Kurzparkzone.parkscheibeKorrekt 550 555 = true ∧ StVO.Kurzparkzone.pruefe zone vorgang = .verletzt .dauerUeberschritten := by
  decide

/-- Grenze beidseitig: Wegfahren um 10:45 (645) wäre noch in Ordnung, um 10:46 (646) nicht. -/
theorem pichler_dauer_grenze :
    StVO.Kurzparkzone.pruefe zone { vorgang with entferntMin := 645 } = .pflichtenErfuellt ∧
    StVO.Kurzparkzone.pruefe zone { vorgang with entferntMin := 646 } = .verletzt .dauerUeberschritten := by
  decide

/-- Der Strafrahmen: Abs 3 lit a (bis 726 Euro, bis zwei Wochen); Abs 6 lit d greift nach der Annahme des Falls nicht (keine abgabenrechtliche Strafbarkeit); mit bejahter Strafbarkeit keine Verwaltungsübertretung, mit offener `offen`. -/
theorem pichler_strafrahmen_kurzparkzone :
    StVO.Strafen.strafrahmen (.tat .abs3litA) { StVO.Strafen.Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := nein } = .rahmen ⟨0, 72600, 0, 336⟩ ∧
    StVO.Strafen.strafrahmen (.tat .abs3litA) { StVO.Strafen.Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := ja } = .keineVerwaltungsuebertretung .litD ∧
    StVO.Strafen.strafrahmen (.tat .abs3litA) { StVO.Strafen.Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := offen } = .offen := by
  decide

/-- Teil 2: Zwei Minuten (120 Sekunden) sind Halten; 300 cm vor dem Schutzweg ohne Lichtzeichen ist das Halten verboten (§ 24 Abs 1 lit c). -/
theorem pichler_halten :
    StVO.HaltenParken.art nein 120 false = .halten ∧ StVO.HaltenParken.schutzwegBereich (some 300) false = ja ∧
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1c (StVO.HaltenParken.schutzwegBereich (some 300) false)) = .verboten .abs1c := by
  decide

/-- Der Rahmen für das Halten vor dem Schutzweg: Abs 3 lit a, weil besonders gefährliche Verhältnisse verneint sind (Annahme des Falls); wären sie bejaht, wäre es Abs 2 lit c, und wären sie offen, bliebe das Ergebnis `offen`. -/
theorem pichler_halten_strafrahmen :
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungParken .abs1c nein nein) StVO.Strafen.Abs6.alleNein = .rahmen ⟨0, 72600, 0, 336⟩ ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungParken .abs1c nein ja) StVO.Strafen.Abs6.alleNein = .rahmen ⟨3600, 218000, 24, 1008⟩ ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungParken .abs1c nein offen) StVO.Strafen.Abs6.alleNein = .offen := by
  decide

/-- Teil 3: Die Pflicht zum Anhalten besteht (Fußgängerin will queren, Gefährdung bejaht, kein Verzicht), und der Rahmen ist der des Abs 2c Z 1. Sind die Gefährdung und die Behinderung beide offen, bleibt das Ergebnis `offen`. -/
theorem pichler_schutzweg :
    StVO.Schutzweg.pflicht false .schutzweg .fussgaenger ja ja ja .sonstiges = .anhalten ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungSchutzweg false ja ja ja nein) StVO.Strafen.Abs6.alleNein = .rahmen ⟨7200, 218000, 24, 1008⟩ ∧
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungSchutzweg false ja offen offen nein) StVO.Strafen.Abs6.alleNein = .offen := by
  decide

/-- Variante: nur behindert, nicht gefährdet: Abs 2c Z 3 mit demselben Rahmen. -/
theorem variante_behinderung :
    StVO.Strafen.strafrahmen (StVO.Strafen.zuordnungSchutzweg false ja nein ja nein) StVO.Strafen.Abs6.alleNein = .rahmen ⟨7200, 218000, 24, 1008⟩ := by
  decide

end AustrianLawLean.Faelle.ParkenSchutzweg
