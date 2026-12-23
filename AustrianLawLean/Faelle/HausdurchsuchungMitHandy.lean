import AustrianLawLean.StGG.Hausrecht
import AustrianLawLean.StGG.Geheimnis
import AustrianLawLean.StPO.Durchsuchung
import AustrianLawLean.StPO.Sicherstellung
import AustrianLawLean.StPO.Ueberwachung
import AustrianLawLean.DSG.Beschraenkung

/-!
# Fall 7.17: Hausdurchsuchung mit Handy (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine
Entscheidung dazu. Er zeigt nur, wie `StGG.Hausrecht` (Art 9 StGG, HausrechtsG §§ 1 bis 3), `StPO.Durchsuchung` (§§ 117, 119 bis 122 StPO),
`StPO.Sicherstellung` (§§ 115f, 115g, 516 Abs 13 StPO), `StGG.Geheimnis` (Art 10a StGG), `StPO.Ueberwachung` (§§ 135, 137 StPO),
`DSG.Beschraenkung` (§ 1 Abs 2 DSG) und `EMRK.Eingriff` (Art 8 EMRK) an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind
**Annahmen des Falls**, keine Aussagen über die Rechtslage.

## Sachverhalt

Gegen Person A läuft seit Oktober 2026 ein Ermittlungsverfahren wegen eines Vermögensdelikts (Strafdrohung für den Fall: Freiheitsstrafe bis zu drei Jahren,
**Annahme**). Am Montag, 14. Dezember 2026, um 6:00 Uhr erscheint die Kriminalpolizei in der Wohnung von A. Sie zeigt eine Anordnung der Staatsanwaltschaft
vor, der eine gerichtliche Bewilligung zugrunde liegt (mit Gründen; **Annahme**: die Gründe sind angegeben, bestimmte Tatsachen liegen vor). Die Beamten fordern A auf, die
Durchsuchung zuzulassen, durchsuchen die Wohnung und nehmen das Mobiltelefon von A mit. Auf dem Telefon sind gespeicherte Chatnachrichten.
Die Bestätigung über die Durchsuchung erhält A am Dienstag, 15. Dezember 2026, um 6:00 Uhr (Variante: um 6:01 Uhr).

Varianten: (B) Es gibt keine Anordnung; die Beamten berufen sich auf Gefahr im Verzug (feststehend gegeben / feststehend nicht gegeben / offen), eine schriftliche Ermächtigung haben sie nicht.
(C) Es wurden Geschäftsräume von A durchsucht, nicht die Wohnung. (D) Beim Mobiltelefon fehlt die gerichtliche Bewilligung; die Beamten sichern es, weil sonst der Verlust der Daten zu befürchten wäre,
und Gefahr im Verzug ist gegeben. (E) Das Verfahren hat am 15. Dezember 2024 begonnen und die Beschlagnahme des Telefons wurde am 31. Dezember 2024 angeordnet. (F) Die Polizei verlangt
vom Anbieter die Verkehrsdaten von A, ohne Bewilligung.

Waren die Durchsuchung und die Beschlagnahme zulässig, und was gilt für die Nachrichten und die Verkehrsdaten?

## Was der Fall zeigt

* **Die Durchsuchung mit Anordnung (`haupt_stpo`, `haupt_hausrecht`, `haupt_art8`):** Wohnung (Hausrecht), Anordnung der Staatsanwaltschaft mit Bewilligung und bestimmten Tatsachen: nach der StPO
  zulässig (Weg `angeordnet`). Unter der Lesart, dass Anordnung mit Bewilligung ein „richterlicher Befehl“ ist (Annahme: begründet), trägt ihn auch das Hausrechtsgesetz (`mitBefehl`). Mit den angenommenen
  Wertungen (Ziel verfolgt, verhältnismäßig) ist der Eingriff nach Art 8 EMRK `gerechtfertigt`.
* **Die Bestätigung auf die Minute (`bestaetigung_grenze`):** Dienstag, 6:00 Uhr (24:00 Stunden) ist rechtzeitig, 6:01 Uhr (24:01) versäumt (§ 122 Abs 3 StPO).
* **Gefahr im Verzug ohne Anordnung (`variante_b`):** Mit Gefahr im Verzug (`ja`) ist die vorläufige Durchsuchung nach § 120 Abs 1 StPO zulässig (Weg `AustrianLawLean.StPO.Durchsuchung.Weg.gefahrImVerzug`); fehlt sie feststehend, ist sie
  unzulässig, auch wenn die bestimmten Tatsachen offen sind; ist sie offen, ist das Ergebnis `offen`, nie „zulässig“. **Die Schranke des Hausrechtsgesetzes:** Fehlt die schriftliche Ermächtigung
  (§ 2 Satz 2 HausrechtsG, **Lesart**: Voraussetzung), ist die Durchsuchung nach dem Hausrechtsgesetz `fehlt` und der Eingriff nach Art 8 EMRK mangels gesetzlicher Grundlage `verletzt`, obwohl die StPO sie zuließe;
  mit Ermächtigung trägt § 2 Satz 1 sie (`ohneBefehlZulaessig gefahrAmVerzug`).
* **Geschäftsräume offen (`variante_c`):** Ob Art 9 StGG Geschäftsräume schützt, entscheidet das Modell nicht; das Ergebnis ist `offen`, auch mit Befehl. Die StPO knüpft dagegen an `lit a` (nicht allgemein zugänglicher Raum) und `lit b` (durch das Hausrecht geschützter Ort) des § 117 Z 2 an; ob ein Geschäftsraum unter `lit a` oder `lit b` einzuordnen ist, hängt an derselben offenen Frage wie Art 9 StGG (siehe `StPO.Durchsuchung`).
* **Das Mobiltelefon (`handy_haupt`, `handy_ohne_bewilligung`, `handy_variante_d`):** Neue Rechtslage (Verfahren 2026): Beschlagnahme von Datenträgern und Daten nur mit Anordnung und gerichtlicher Bewilligung
  (§ 115f Abs 2 StPO). Ohne Bewilligung und ohne Gefahr im Verzug in einem der drei Fälle ist sie unzulässig; bei Gefahr im Verzug und drohendem Verlust darf die Kriminalpolizei von sich aus sichern, die
  vorläufige **Einsicht** in die Daten ist dann ebenfalls erlaubt (`einsichtVorlaeufig`, Lesart nach dem Ausschussbericht; nach der Gegenlesart nur im Fall des flüchtigen Beschuldigten).
* **Die Zeitgrenze (`variante_e`):** Verfahren am 15. 12. 2024 begonnen, Beschlagnahme am 31. 12. 2024 angeordnet: alte Rechtslage (nur Staatsanwaltschaft, § 110 Abs 2 StPO); am 1. 1. 2025 angeordnet: neue Rechtslage mit
  gerichtlicher Bewilligung (§ 516 Abs 13 StPO). Der VfGH hat die alte Fassung wegen fehlender richterlicher Kontrolle aufgehoben (G352/2021, siehe Praxisfall 24).
* **Gespeicherte Chatnachrichten (`nachrichten`):** Ob Art 10a StGG auf dem Gerät gespeicherte Nachrichten schützt, ist offen (die gelesenen Rechtssätze nennen nur Nachrichten, die im Wege des Fernmeldeverkehrs übermittelt werden):
  Ergebnis `offen`, auch mit Befehl. Die Auslesung unterliegt jedenfalls Art 8 EMRK und § 1 Abs 2 DSG (`datenschutz`).
* **Verkehrsdaten beim Anbieter (`variante_f`):** Nicht von Art 10a geschützt (`Geheimnis.Ergebnis.nichtBetroffen`), aber die StPO verlangt Anordnung und gerichtliche Bewilligung (§ 135 Abs 2, § 137 Abs 1): ohne Bewilligung unzulässig.
* **Datenschutz (`datenschutz`):** Die Beschlagnahme des Handys ist eine Beschränkung des Geheimhaltungsanspruchs durch eine Behörde (§ 1 Abs 2 DSG): mit Gesetz, Ziel und gelindestem Mittel `ja` gerechtfertigt;
  ist das gelindeste Mittel offen (etwa eine Datenspiegelung statt der Wegnahme), bleibt das Ergebnis `offen`; fehlt es feststehend, ist der Eingriff verletzt.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in den Modulen `StGG/Hausrecht.lean` (Art 9 StGG, `NOR12000065`; HausrechtsG §§ 1 bis 6, `NOR12000045` ff),
`StPO/Durchsuchung.lean` (§§ 117, 119, 120, 121, 122), `StPO/Sicherstellung.lean` (§§ 110, 111, 115f, 115g, 516 Abs 13), `StGG/Geheimnis.lean` (Art 10, 10a),
`StPO/Ueberwachung.lean` (§§ 134, 135, 137, 138), `DSG/Beschraenkung.lean` (§ 1 Abs 2 und 4) und `EMRK/Eingriff.lean` (Art 8). Judikatur (in den Modulen zitiert): VfGH G72/2019 (Hausdurchsuchung),
G352/2021 (Sicherstellung von Datenträgern), B1031/11 und G223/2016 (Schutz von Inhaltsdaten), OGH RS0131252 und RS0125171.

## Nicht modelliert

* Die Berufsgeheimnisträger (§ 157 StPO), die Beiziehung von Zeugen (§ 121 Abs 2), das Anwesenheitsrecht, die Verwertbarkeit der Ergebnisse bei Rechtsverletzungen, der Rechtsschutz (Einspruch, Beschwerde), die Auswertung der Daten.
* Ob die Verhältnismäßigkeit, das legitime Ziel und die Begründung der Anordnung tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.17 (erfunden, ohne Aktenzahl): Hausdurchsuchung mit Handy, StPO, HausrG, Art 8 EMRK, Sicherstellung des Handys, Überwachung von Nachrichten, DSG; sechs Varianten | `haupt_stpo`, `haupt_hausrecht`, `haupt_art8`, `bestaetigung_grenze`, `handy_haupt`, `handy_ohne_bewilligung`, `handy_variante_d`, `nachrichten`, `datenschutz`

namespace AustrianLawLean.Faelle.HausdurchsuchungMitHandy

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StGG
open AustrianLawLean.StPO

/-- Die Durchsuchung im Hauptfall: Wohnung, Anordnung der Staatsanwaltschaft, gerichtliche Bewilligung, bestimmte Tatsachen (**Annahme**). -/
def hauptDurchsuchung : Durchsuchung.Lage :=
  { ort := .hausrechtGeschuetzt, angeordnet := true, bewilligt := true, tatsachen := .ja }

/-- Hauptfall nach der StPO: zulässig auf dem Weg der Anordnung. -/
theorem haupt_stpo : Durchsuchung.pruefe hauptDurchsuchung = .zulaessig .angeordnet := by decide

/-- Hauptfall nach dem Hausrechtsgesetz (Lesart: Anordnung mit Bewilligung ist ein richterlicher Befehl; Befehl begründet: **Annahme**). -/
theorem haupt_hausrecht :
    Hausrecht.pruefe (Durchsuchung.hausrechtLage hauptDurchsuchung .wohnung .ja .nein) = .mitBefehl := by decide

/-- Hauptfall nach Art 8 EMRK (Annahmen: Schutzbereich, Zielverfolgung und Verhältnismäßigkeit `ja`): gerechtfertigt; ist die Verhältnismäßigkeit offen, bleibt es offen. -/
theorem haupt_art8 :
    EMRK.Eingriff.pruefe EMRK.Eingriff.art8
      (Durchsuchung.art8Sachverhalt hauptDurchsuchung .mitBefehl .ja .ja .ja) = .gerechtfertigt ∧
    EMRK.Eingriff.pruefe EMRK.Eingriff.art8
      (Durchsuchung.art8Sachverhalt hauptDurchsuchung .mitBefehl .ja .ja .offen) = .offen .verhaeltnismaessigkeit := by decide

/-- Die Bestätigung nach § 122 Abs 3 StPO: Durchsuchung am Montag, 14. 12. 2026, 6:00 Uhr; Bestätigung am Dienstag um 6:00 Uhr rechtzeitig, um 6:01 Uhr versäumt. -/
theorem bestaetigung_grenze :
    let b := Zeitpunkt.um ⟨2026, 12, 14⟩ 6 0
    Durchsuchung.pruefeBestaetigung b (some (Zeitpunkt.um ⟨2026, 12, 15⟩ 6 0)) b = .rechtzeitig ∧
    Durchsuchung.pruefeBestaetigung b (some (Zeitpunkt.um ⟨2026, 12, 15⟩ 6 1)) b = .versaeumt := by decide

/-- Variante B: ohne Anordnung. Gefahr im Verzug `ja` mit bestimmten Tatsachen: zulässig (vorläufig); `nein`: unzulässig (auch bei offenen Tatsachen); offen: offen. Hausrechtsgesetz ohne schriftliche Ermächtigung: `fehlt`, mit
    Ermächtigung: zulässig nach § 2 Satz 1; Art 8 EMRK ohne Ermächtigung: verletzt (keine gesetzliche Grundlage). -/
theorem variante_b :
    let ja : Durchsuchung.Lage := { ort := .hausrechtGeschuetzt, tatsachen := .ja, gefahrImVerzug := .ja }
    Durchsuchung.pruefe ja = .zulaessig .gefahrImVerzug ∧
    Durchsuchung.pruefe { ja with gefahrImVerzug := .nein, tatsachen := .offen } = .unzulaessig .keineAnordnungKeineGefahr ∧
    Durchsuchung.pruefe { ja with gefahrImVerzug := .offen } = .offen ∧
    Hausrecht.pruefe (Durchsuchung.hausrechtLage ja .wohnung .nein .nein) = .fehlt ∧
    Hausrecht.pruefe (Durchsuchung.hausrechtLage ja .wohnung .nein .ja) = .ohneBefehlZulaessig .gefahrAmVerzug ∧
    EMRK.Eingriff.pruefe EMRK.Eingriff.art8
      (Durchsuchung.art8Sachverhalt ja (Hausrecht.pruefe (Durchsuchung.hausrechtLage ja .wohnung .nein .nein)) .ja .ja .ja) =
        .verletzt .keineGesetzlicheGrundlage := by decide

/-- Variante C: Geschäftsräume: Das Hausrechtsgesetz entscheidet das Modell nicht (`offen`), auch mit begründetem Befehl. -/
theorem variante_c :
    Hausrecht.pruefe (Durchsuchung.hausrechtLage hauptDurchsuchung .geschaeftsraum .ja .nein) = .offen := by decide

/-- Das Handy im Hauptfall: Verfahren 2026, neue Rechtslage, gerichtliche Bewilligung erforderlich und vorhanden (Anordnung, Bewilligung, Erforderlichkeit und bestimmte Tatsachen: **Annahmen**). -/
def handyHaupt : Sicherstellung.DatenLage :=
  { angeordnet := true, bewilligt := true, erforderlich := .ja, tatsachen := .ja }

/-- Hauptfall: zulässig; die Rechtslage ist die neue und fordert die gerichtliche Bewilligung. -/
theorem handy_haupt :
    Sicherstellung.rechtslage ⟨2026, 10, 1⟩ ⟨2026, 12, 14⟩ = .neu ∧
    Sicherstellung.kontrolle .neu .datentraeger = .gerichtlicheBewilligung ∧
    Sicherstellung.pruefeDaten handyHaupt = .zulaessig .angeordnet := by decide

/-- Ohne Bewilligung und ohne Fall des § 115f Abs 4: unzulässig; die Anordnung allein genügt nicht. -/
theorem handy_ohne_bewilligung :
    Sicherstellung.pruefeDaten { handyHaupt with bewilligt := false } = .unzulaessig .keineBewilligungKeineGefahr := by decide

/-- Variante D: Ohne Bewilligung, aber Verlust der Daten zu befürchten und Gefahr im Verzug: die Kriminalpolizei darf von sich aus sichern; sie darf auch vorläufig Einsicht nehmen; nach der engeren Gegenlesart nicht. -/
theorem handy_variante_d :
    Sicherstellung.pruefeDaten
      { erforderlich := .ja, tatsachen := .ja, gefahrFall := some .verlustZuBefuerchten, gefahrImVerzug := .ja, fallGegeben := .ja } =
        .zulaessig .vonSichAus ∧
    Sicherstellung.einsichtVorlaeufig
      { erforderlich := .ja, tatsachen := .ja, gefahrFall := some .verlustZuBefuerchten, gefahrImVerzug := .ja, fallGegeben := .ja } = .ja ∧
    Sicherstellung.einsichtVorlaeufigEng
      { erforderlich := .ja, tatsachen := .ja, gefahrFall := some .verlustZuBefuerchten, gefahrImVerzug := .ja, fallGegeben := .ja } = .nein := by decide

/-- Variante E: Verfahren am 15. 12. 2024, Anordnung am 31. 12. 2024: alte Rechtslage, nur die Staatsanwaltschaft; Anordnung am 1. 1. 2025: neue Rechtslage. -/
theorem variante_e :
    Sicherstellung.rechtslage ⟨2024, 12, 15⟩ ⟨2024, 12, 31⟩ = .alt ∧
    Sicherstellung.kontrolle .alt .datentraeger = .nurStaatsanwaltschaft ∧
    Sicherstellung.rechtslage ⟨2024, 12, 15⟩ ⟨2025, 1, 1⟩ = .neu := by decide

/-- Die gespeicherten Chatnachrichten: Art 10a schützt sie nach den gelesenen Rechtssätzen nicht ausdrücklich: `offen`, auch mit Befehl und gesetzlicher Grundlage. -/
theorem nachrichten :
    Geheimnis.pruefe { akteur := .staat, daten := .gespeicherteNachricht, richterlicherBefehl := true, gesetzlicheGrundlage := .ja } = .offen := by
  decide

/-- Variante F: Verkehrsdaten beim Anbieter: von Art 10a nicht geschützt (`nichtBetroffen`), nach der StPO aber nur mit Anordnung und Bewilligung. -/
theorem variante_f :
    Geheimnis.pruefe { akteur := .staat, daten := .verkehrsdaten } = .nichtBetroffen ∧
    Ueberwachung.pruefe { massnahme := .verkehrsdatenAuskunft, angeordnet := true, erforderlich := .ja } = .unzulaessig .formFehlt ∧
    Ueberwachung.pruefe { massnahme := .verkehrsdatenAuskunft, angeordnet := true, bewilligt := true, erforderlich := .ja } = .zulaessig := by
  decide

/-- Datenschutz (§ 1 Abs 2 DSG): Beschlagnahme des Handys durch eine Behörde mit Gesetz, Ziel, überwiegendem Interesse und gelindestem Mittel: gerechtfertigt; gelindestes Mittel offen: offen; feststehend nicht: verletzt. -/
theorem datenschutz :
    let l : DSG.Beschraenkung.Lage :=
      { schutzwuerdigesInteresse := .ja, zustimmung := .nein, lebenswichtig := .nein, gesetz := .ja,
        ziel := some .verbrechensverhuetung, zielVerfolgt := .ja, ueberwiegend := .ja, gelindestesMittel := .ja }
    DSG.Beschraenkung.beschraenkung l = .gerechtfertigt ∧
    DSG.Beschraenkung.beschraenkung { l with gelindestesMittel := .offen } = .offen .verhaeltnismaessigkeit ∧
    DSG.Beschraenkung.beschraenkung { l with gelindestesMittel := .nein } = .verletzt .unverhaeltnismaessig := by decide

end AustrianLawLean.Faelle.HausdurchsuchungMitHandy
