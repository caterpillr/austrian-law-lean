import AustrianLawLean.FMedG.Zulaessigkeit
import AustrianLawLean.FMedG.Verfahren
import AustrianLawLean.FMedG.Spende
import AustrianLawLean.IVFFondsG.Anspruch
import AustrianLawLean.FMedG.Strafen
import AustrianLawLean.FMedG.Uebergang
import AustrianLawLean.FMedG.Einrichtung
import AustrianLawLean.FMedG.Aufzeichnungen

/-!
# Fragen: Kinderwunsch und Fortpflanzungsmedizin

Beispielfragen an die Module `FMedG/Zulaessigkeit.lean`, `FMedG/Verfahren.lean`, `FMedG/Spende.lean`,
`FMedG/Strafen.lean`, `FMedG/Uebergang.lean`, `FMedG/Einrichtung.lean`, `FMedG/Aufzeichnungen.lean` und
`IVFFondsG/Anspruch.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module, besonders die Lesarten zu
Geburtstagen und Fristen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderwunsch

/-! ## Kinderwunsch und Fortpflanzungsmedizin -/

open IVFFondsG.Anspruch in
/-- **Frage:** Ich werde am 1. März 2027 vierzig. Zahlt der IVF-Fonds noch, wenn der Versuch am 28. Februar 2027 mit der
    ersten Verordnung von Arzneimitteln beginnt, und wenn er am 1. März beginnt? Alle übrigen Voraussetzungen sind erfüllt.
    **Antwort:** Ja am 28. Februar, nein am 1. März. Maßgeblich ist der Beginn des Versuchs (§ 1a Abs 3, § 4 Abs 4 Z 1
    IVF-Fonds-Gesetz); am 40. Geburtstag gilt das Lebensjahr im Modell als vollendet. -/
theorem frage_vierzigster_geburtstag :
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩, beginn := ⟨2027, 2, 28⟩ } = .anspruch ∧
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩, beginn := ⟨2027, 3, 1⟩ } = .keinAnspruch .frauZuAlt := by
  decide

open IVFFondsG.Anspruch in
/-- **Frage:** Wir hatten vier vom Fonds mitfinanzierte Versuche ohne Schwangerschaft. Zahlt der Fonds einen fünften?
    **Antwort:** Nein. § 4 Abs 2 IVF-Fonds-Gesetz begrenzt auf vier Versuche pro Paar; vier weitere gibt es erst nach einer
    Schwangerschaft im Sinn des § 1a Abs 2. Keiner der vier endete mit einer Eileiterschwangerschaft (dazu
    `frage_nach_eileiterschwangerschaft`). -/
theorem frage_fuenfter_versuch :
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolglos] = false := by
  decide

open FMedG.Zulaessigkeit in
/-- **Frage:** Wir sind zwei Frauen in eingetragener Partnerschaft und keine von uns ist unfruchtbar. Dürfen wir uns mit dem
    Samen eines Spenders behandeln lassen? **Antwort:** Ja, wenn auch das Verfahren eingehalten ist. § 2 Abs 2 Z 3 FMedG lässt
    die Behandlung bei einer von zwei Frauen in eingetragener Partnerschaft oder Lebensgemeinschaft ohne weitere Indikation
    zu, § 3 Abs 2 den Samen eines Dritten. Dafür braucht es eine zugelassene Krankenanstalt (§ 11), die Beratung durch einen
    Notar und die Zustimmung als Notariatsakt (§ 7 Abs 4, § 8 Abs 1) sowie die ärztliche Beratung spätestens 14 Tage vorher (§ 7 Abs 1).
    Der IVF-Fonds zahlt aber nur bei einer in § 4 Abs 1 IVF-Fonds-Gesetz genannten Sterilität. -/
theorem frage_zwei_frauen :
    pruefen { beziehung := .eingetragenePartnerschaft, paarung := .zweiFrauen, beziehungAufrecht := true } = .zulaessig ∧
    fremdsamen .eingetragenePartnerschaft .zweiFrauen false = .zulaessig ∧
    ort .samenEinbringen .dritte = .nurZugelasseneKrankenanstalt ∧
    FMedG.Verfahren.notariatsaktNoetig .eingetragenePartnerschaft true = true ∧
    FMedG.Verfahren.notarBeratungNoetig .eingetragenePartnerschaft true = true := by
  decide

open FMedG.Spende in
/-- **Frage:** Ich bin 31 Jahre alt. Darf ich Eizellen für eine andere Frau spenden? Mein Partner, 35, möchte Samen
    spenden. Beide stimmen wir schriftlich zu. **Antwort:** Nein für die Eizellen; beim Alter ja für den Samen. Eizellen für
    eine dritte Person dürfen nur bis zum vollendeten 30. Lebensjahr entnommen werden (§ 2b Abs 2 FMedG); für Samen verlangt
    § 13 Abs 1 nur das vollendete 18. Lebensjahr. Außerdem gelten für die Spende die Überlassung an nur eine Krankenanstalt
    (§ 14 Abs 1, nicht modelliert), höchstens drei Paare (§ 14 Abs 2) und kein Entgelt über die Barauslagen (§ 16 Abs 1). -/
theorem frage_spende_alter :
    spendeZulaessig .eizellen ⟨1995, 6, 1⟩ ⟨2026, 12, 12⟩ ⟨2027, 1, 15⟩ true = false ∧
    spendeZulaessig .samen ⟨1991, 6, 1⟩ ⟨2026, 12, 12⟩ ⟨2027, 1, 15⟩ true = true := by
  decide

open FMedG.Spende in
/-- **Frage:** Ich möchte im Februar 2027 ohne medizinischen Grund Eizellen einfrieren lassen. Geht das, und ab wann ist es
    anders? **Antwort:** Nein im Februar 2027: Bis zum 31. März 2027 ist die Entnahme ohne medizinische Indikation nach
    § 2b Abs 1 FMedG in der Lesart des VfGH unzulässig. Ab dem 1. April 2027 ist Abs 1 aufgehoben (VfGH G52/2024); dann begrenzt
    § 2b die Entnahme für die eigene spätere Behandlung nicht mehr. Ob der Gesetzgeber bis dahin neue Regeln erlässt, sagt das Modell nicht. -/
theorem frage_social_egg_freezing :
    vorsorge { entnahme := ⟨2027, 2, 15⟩, ernsteGefahr := .nein } = .unzulaessig ∧
    vorsorge { entnahme := ⟨2027, 4, 1⟩, ernsteGefahr := .nein } = .keineSchrankeIn2b := by
  decide

open FMedG.Verfahren in
/-- **Frage:** Wir haben unsere Zustimmung als Notariatsakt am 15. März 2025 unterschrieben. Darf der Embryotransfer am
    16. März 2027 noch darauf gestützt werden? **Antwort:** Nein. Die Zustimmung darf beim Einbringen nicht älter als zwei
    Jahre sein (§ 8 Abs 5 FMedG); am 15. März 2027 wäre es im Modell noch gegangen. -/
theorem frage_zustimmung_zwei_jahre :
    zustimmungAktuell ⟨2025, 3, 15⟩ ⟨2027, 3, 16⟩ = false ∧ zustimmungAktuell ⟨2025, 3, 15⟩ ⟨2027, 3, 15⟩ = true := by
  decide

open IVFFondsG.Anspruch in
/-- **Frage:** Wir sind zwei Frauen. Ich will das Kind austragen und bin gesund, meine Partnerin hat eine Endometriose. Zahlt
    der IVF-Fonds? **Antwort:** Nein, im Modell. Nach den Erläuterungen (445 BlgNR 25. GP) muss die Indikation nach § 4 Abs 1
    Z 1 IVF-Fonds-Gesetz bei der Frau vorliegen, die das Kind austragen will; der Wortlaut („Sterilität der Frau“) sagt nicht,
    bei welcher. -/
theorem frage_partnerin_steril :
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [], sterilitaetPartnerin := [.endometriose] } =
      .keinAnspruch .keineGenannteSterilitaet := by
  decide

open IVFFondsG.Anspruch in
/-- **Frage:** Von unseren vier Versuchen endete einer mit einer dokumentierten Eileiterschwangerschaft. Zahlt der Fonds einen
    fünften? Die anderen drei waren erfolglos, die übrigen Voraussetzungen sind erfüllt. **Antwort:** Das ist nach so einem
    Verlust leider nicht eindeutig geregelt. Offen, wenn die
    Eileiterschwangerschaft behandelt werden musste. Nach den Erläuterungen (464 BlgNR 24. GP) ist dann von einer Schwangerschaft auszugehen; § 1a Abs 2 verlangt aber eine „intakte Schwangerschaft“.
    Hat sie sich ohne Behandlung von selbst zurückgebildet: Nein, auch nach den Erläuterungen. Lehnt der Fonds ab, kann man
    ausdrücklich einen Bescheid verlangen (§ 6 Abs 1); über Streitigkeiten entscheidet das Arbeits- und Sozialgericht (§ 6 Abs 2). -/
theorem frage_nach_eileiterschwangerschaft :
    anspruchW { muster with bisher := [erfolglos, erfolglos, eileiter, erfolglos] } = .offen ∧
    anspruchW { muster with bisher :=
      [erfolglos, erfolglos, { eileiter with eileiterSpontanRueckgebildet := true }, erfolglos] } = .nein := by
  decide

open FMedG.Strafen in
/-- **Frage:** Ein Arzt hat 2026 eine Behandlung ohne die vorgeschriebene Zustimmung durchgeführt. Drohen ihm mehr als
    36 000 Euro? **Antwort:** Ja, bis zu 50 000 Euro (§ 23 Abs 1 Z 1, Abs 2 Z 1 FMedG), wenn die Tat nicht gerichtlich
    strafbar ist (§ 25 Abs 1). Für eine Tat vom 1. Jänner 2002 bis 23. Februar 2015 wäre das Höchstmaß 36 000 Euro gewesen (§ 26 Abs 5).
    Zuständig ist der Landeshauptmann (§ 25 Abs 4), nicht die Bezirkshauptmannschaft. -/
theorem frage_strafe_arzt :
    ahndung .p23Behandlung ⟨2026, 5, 4⟩ .ja .nein false = .verwaltungsstrafe ⟨50000, 14⟩ ∧
    rahmen .p23Behandlung ⟨2015, 2, 23⟩ .ja = .strafe ⟨36000, 14⟩ := by
  decide

open FMedG.Uebergang in
/-- **Frage:** Wir sind zwei Frauen in Lebensgemeinschaft. War die Insemination mit Spendersamen im Jänner 2015 schon nach
    den §§ 2 und 3 FMedG möglich? **Antwort:** Ja nach diesen beiden Paragraphen: Der VfGH hatte die Schranke
    „verschiedenen Geschlechts“ und die Samenschranke mit Ablauf des 31. Dezember 2014 aufgehoben (G16/2013). Die übrigen
    Voraussetzungen (Meldung oder Zulassung, Beratung, Zustimmung) sind damit nicht geprüft. Am 31. Dezember 2014 war es
    unzulässig. -/
theorem frage_jaenner_2015 :
    pruefenAm musterFrauen musterKeimzellen ⟨2015, 1, 15⟩ = .altErfuellt ∧
    pruefenAm musterFrauen musterKeimzellen ⟨2014, 12, 31⟩ = .altUnzulaessig .gleichesGeschlecht := by
  decide

open FMedG.Aufzeichnungen in
/-- **Frage:** Unser Kind wurde 2012 mit einer Samenspende gezeugt. Aus medizinischen Gründen möchte ich als
    obsorgeberechtigte Person Auskunft über den Spender. Genügt ein Antrag bei der Klinik? **Antwort:** Nein. Für
    Fortpflanzungen vor dem 24. Februar 2015 verlangt § 20 Abs 2 in der alten Fassung zusätzlich die
    pflegschaftsgerichtliche Genehmigung (§ 26 Abs 3 FMedG, **Lesart**). Vorausgesetzt ist eine zum Wohl des Kindes medizinisch begründete
    Ausnahme. -/
theorem frage_auskunft_altfall :
    ausnahmeAuskunft ⟨2012, 6, 1⟩ .ja false = .nurMitPflegschaftsgericht ∧
    ausnahmeAuskunft ⟨2012, 6, 1⟩ .ja true = .erteilen := by
  decide

open FMedG.Aufzeichnungen in
/-- **Frage:** Die Klinik hat Unterlagen über eine Behandlung vom 1. März 2000. Darf sie diese jetzt, am 25. Dezember 2026,
    vernichten? **Antwort:** Nein. Die 30 Jahre laufen noch (Beginn der Frist: hier der Behandlungstag, **Annahme**), und
    danach sind die Unterlagen dem Landeshauptmann zu übermitteln, nicht zu vernichten (§ 18 Abs 3 FMedG). -/
theorem frage_unterlagen_2000 :
    pflichtAm .behandlung ⟨2000, 3, 1⟩ ⟨2026, 12, 25⟩ false = .aufbewahren ∧
    pflichtAm .behandlung ⟨2000, 3, 1⟩ ⟨2030, 3, 2⟩ false = .anLandeshauptmannUebermitteln := by
  decide

open FMedG.Einrichtung FMedG.Zulaessigkeit in
/-- **Frage:** Reicht es, wenn ein Frauenarzt dem Landeshauptmann seine Absicht meldet, um eine In-vitro-Fertilisation in der
    Ordination durchzuführen? **Antwort:** Nein. Die Meldung genügt nur für die Insemination mit dem Samen des Partners
    (§ 5 Abs 1 FMedG); für die In-vitro-Fertilisation braucht es die Zulassung einer Krankenanstalt (§ 5 Abs 2). -/
theorem frage_meldung_ivf :
    erforderlich .vereinigungAusserhalb .desPaares = .zulassung ∧
    erforderlich .samenEinbringen .desPaares = .meldung := by
  decide

end AustrianLawLean.Fragen.Kinderwunsch
