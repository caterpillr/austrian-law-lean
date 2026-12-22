import AustrianLawLean.IntG.Zielgruppen
import AustrianLawLean.IntG.Vereinbarung
import AustrianLawLean.IntG.Strafen

/-!
# Fragen: Integrationsgesetz (Deutschkurse, Integrationsvereinbarung, Strafe)

Beispielfragen an die Module des Pakets „Integrationsgesetz“ (`IntG.Zielgruppen`, `IntG.Vereinbarung`, `IntG.Strafen`). Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Integration

open AustrianLawLean.Grundlagen

/-! ## Deutschkurse und Wertekurse -/

open IntG.Zielgruppen in
/-- **Frage:** Mein Sohn (geboren am 1. 6. 2012) hat seit 2020 Asyl. Muss ihm am 13. 12. 2026 ein Deutschkurs nach § 4 IntG zur Verfügung gestellt werden?
    **Antwort:** Nein, noch nicht: § 4 Abs 1 IntG gibt Deutschkurse erst „ab dem vollendeten 15. Lebensjahr“. Ab 1. 6. 2027 schon (Annahme: Der
    Status wurde nach dem 1. 1. 2015 zuerkannt). -/
theorem frage_asyl_sohn_14 :
    deutschkursParagraph4 { gruppe := .asylberechtigt, geburt := ⟨2012, 6, 1⟩, statusZuerkannt := some ⟨2020, 5, 1⟩,
                             sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false } ⟨2026, 12, 13⟩ = .nein ∧
    deutschkursParagraph4 { gruppe := .asylberechtigt, geburt := ⟨2012, 6, 1⟩, statusZuerkannt := some ⟨2020, 5, 1⟩,
                             sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false } ⟨2027, 6, 1⟩ = .ja := by
  decide

/-! ## Integrationsvereinbarung -/

open IntG.Vereinbarung in
/-- **Frage:** Ich habe am 15. 3. 2025 erstmals eine „Niederlassungsbewilligung“ bekommen. Bis wann muss ich das Modul 1 der Integrationsvereinbarung erfüllen, und was
    ändert sich, wenn mir die Behörde auf Antrag mit Bescheid zwölf Monate gewährt?
    **Antwort:** Bis 15. 3. 2027 (zwei Jahre, § 9 Abs 2); mit einer Verlängerung um zwölf Monate bis 15. 3. 2028. Eine Verlängerung ohne Bescheid gibt es nicht.
    Die Nichterfüllung kann auch den Aufenthaltstitel betreffen (etwa § 52 Abs 4 Z 5 FPG); das prüft das Modell nicht, dafür an eine Beratungsstelle oder die Behörde wenden. -/
theorem frage_modul1_frist :
    fristEnde ⟨2025, 3, 15⟩ 0 [] = ⟨2027, 3, 15⟩ ∧ fristEnde ⟨2025, 3, 15⟩ 0 [⟨12, true, true⟩] = ⟨2028, 3, 15⟩ ∧
    fristEnde ⟨2025, 3, 15⟩ 0 [⟨12, false, true⟩] = ⟨2027, 3, 15⟩ := by
  decide

open IntG.Vereinbarung in
/-- **Frage:** Ich habe ein Gutachten des Amtsarztes; die Behörde hält mir die Erfüllung für nicht zumutbar, die Erkrankung ist aber nicht
    auf Dauer. Befreit mich das vom Modul 1? Und vom Modul 2 für den Daueraufenthalt?
    **Antwort:** Ja beim Modul 1 (Annahme: Die Unzumutbarkeit ist bejaht); § 9 Abs 5 Z 2 verlangt keinen dauerhaft schlechten Gesundheitszustand (VwGH Ra 2020/22/0027). Nein beim Modul 2: § 10 Abs 3 Z 2 befreit
    nur bei dauerhaft schlechtem Gesundheitszustand. -/
theorem frage_gesundheit_modul1_modul2 :
    ({ gutachten := true, unzumutbar := .ja, dauerhaft := .nein } : Gesundheit).modul1 = .ja ∧
    ({ gutachten := true, unzumutbar := .ja, dauerhaft := .nein } : Gesundheit).modul2 = .nein := by
  decide

open IntG.Vereinbarung in
/-- **Frage:** Ich habe ein B1-Zertifikat eines Sprachinstituts, aber nicht die Integrationsprüfung des Integrationsfonds gemacht. Erfüllt das das Modul 1?
    **Antwort:** Nein: Der Nachweis ist die Integrationsprüfung des ÖIF mit Sprach- und Werteinhalten (§ 9 Abs 4 Z 1, § 11 Abs 2; VwGH Ra 2024/22/0102); ein Sprachzertifikat
    allein ersetzt sie nicht. Ein Schulabschluss, der der allgemeinen Universitätsreife oder dem Abschluss einer berufsbildenden mittleren Schule entspricht, oder die „Rot-Weiß-Rot – Karte“ würde allerdings genügen (§ 9 Abs 4 Z 3 und 4).
    Vorbehalt: Ein Nachweis nach der früheren Z 2 aus dem Zertifizierungszeitraum gilt weiter (§ 28 Abs 5), und wer das
    Modul 1 nach dem alten § 14a NAG erfüllt hat oder davon ausgenommen war, hat es (§ 81 Abs 36 bis 38 NAG). -/
theorem frage_zertifikat_reicht_nicht :
    ({ sprache := true, werte := false } : Pruefung).bestanden = false ∧ modul1Erfuellt nachweisKein = .nein ∧
    modul1Erfuellt { nachweisKein with titel := .rwrKarte } = .ja ∧ modul1Erfuellt { nachweisKein with schulabschluss := .ja } = .ja ∧
    modul1Erfuellt { nachweisKein with altNachweis := true } = .ja ∧ modul1Erfuellt { nachweisKein with altNagErfuellt := true } = .ja := by
  decide

open IntG.Vereinbarung in
/-- **Frage:** Meine Frau besucht einen Integrationskurs für 1 200 Euro, war bei 80 von 100 Einheiten anwesend und besteht die Integrationsprüfung zwölf Monate, nachdem sie
    erfüllungspflichtig wurde. Wie viel ersetzt der Bund (angenommen, es gibt keinen Höchstsatz)?
    **Antwort:** 600 Euro (50 v.H., § 14 Abs 1), denn sie war bei mindestens 75 v.H. der Einheiten und hat die Prüfung binnen 18 Monaten geschafft (Annahme: Sie gehört zu den
    Familienangehörigen nach § 47 Abs 2 NAG). -/
theorem frage_kostenbeteiligung :
    kostenbeteiligung true 80 100 (some ⟨2026, 3, 1⟩) ⟨2025, 3, 1⟩ 0 = .ja ∧ bundeserstattung 120000 none = 60000 := by
  decide +kernel

/-! ## Strafe -/

open IntG.Strafen in
/-- **Frage:** Ich habe das Modul 1 nicht binnen zwei Jahren geschafft, ohne mich darum zu kümmern. Wie hoch ist die Geldstrafe höchstens, und ist die Sache nach zwei Jahren verjährt?
    **Antwort:** Bis zu 500 Euro (§ 23 Abs 1), im Fall der Uneinbringlichkeit bis zu zwei Wochen Freiheitsstrafe. Verjährt ist sie nicht allein durch Zeitablauf: Nach dem VwGH
    (Ro 2019/22/0002) ist es ein Dauerdelikt, die Verfolgungsverjährung beginnt erst mit der Nachholung des Nachweises (Annahme: Die Gründe sind ausschließlich Ihnen zuzurechnen).
    Die Nichterfüllung kann auch den Aufenthaltstitel betreffen (etwa § 52 Abs 4 Z 5 FPG); das prüft das Modell nicht, dafür an eine Beratungsstelle oder die Behörde wenden. -/
theorem frage_strafe_modul1 :
    abs1.bisCent = 50000 ∧ abs1.ersatzWochen = 2 ∧ tatAbs1 none = none ∧
    (tatAbs1 (some ⟨2025, 6, 1⟩)).map
      (fun t => VStG.Verjaehrung.pruefe none t 0 [AVG.Fristen.tagNr 2025 7 1] (AVG.Fristen.tagNr 2025 9 1)) = some .nichtVerjaehrt := by
  decide

end AustrianLawLean.Fragen.Integration
