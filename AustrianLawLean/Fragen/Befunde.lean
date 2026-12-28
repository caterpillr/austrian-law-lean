import AustrianLawLean.Befunde.Register
import AustrianLawLean.ZustG.Uebersendung
import AustrianLawLean.ZustG.OeffentlicheBekanntmachung
import AustrianLawLean.StGB.Ersatzfreiheitsstrafe
import AustrianLawLean.StGB.Erschwerungsgruende
import AustrianLawLean.StGB.Bewaehrungshilfe
import AustrianLawLean.ABGB.MuendelsichereLiegenschaften
import AustrianLawLean.ABGB.Uferbefestigung
import AustrianLawLean.ABGB.BessererKaeufer
import AustrianLawLean.KSchG.Heimvertrag

/-!
# Fragen: Befunde und Register, Zustellung durch Übersendung, weitere Mehrdeutigkeiten

Beispielfragen an die Module von AP 176 (`Grundlagen.Befund`, `Befunde.Register`, `ZustG.Uebersendung`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Ein Befund über das Modell ist kein
Fehler des Gesetzes; die Verschiebungslesarten der Zustellfiktion sind Lesarten des Modells, keine Entscheidung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Befunde

/-! ## Befunde und ihre Belege -/

open Grundlagen.Befund in
/-- **Frage:** Eine Formel im Gesetz lässt zwei Lesarten zu. Genügt als Befund „mehrdeutig“, dass die beiden Lesarten bei einem einzigen Fall verschieden ausgehen?
    **Antwort:** Ja, nach der Definition `Mehrdeutigkeit` genügt ein Fall (das legt das Modell fest, kein Gesetz). Ein solcher Fall: Bei der Jahresvignette 2026 geht die Zulässigkeit der Klebevignette nach der wörtlichen Lesart der Formel „ab dem 1. Dezember 2026 … berechtigen“ anders aus als nach der
    Beginn-Lesart (`BStMG.Vignette`). Wie oft die Lesarten abweichen, sagt die Art nicht; sie sagt auch nicht, welche Lesart das Gesetz meint. -/
theorem frage_ein_fall_genuegt :
    Mehrdeutigkeit (fun v : BStMG.Vignette.Vignette => v.klebevignetteZulaessig .wortlaut)
      (fun v => v.klebevignetteZulaessig .beginn) :=
  Befunde.Register.befund_vignette

/-- **Frage:** Was heißt es, dass ein Befund im Register formal belegt ist: Ist er belegt, wenn die Aussage in der Form seiner Art bewiesen ist?
    **Antwort:** Ja, belegt heißt im Modell nur: bewiesen. Jeder der 41 Einträge des Registers trägt den Beweis seiner Aussage (27 Mehrdeutigkeiten, 10 tote Verweise, ein Widerspruch, ein Schwellenfehler,
    eine Lücke, ein Leerlauf). Dass die Aussage die Rechtslage richtig beschreibt oder einen Fehler des Gesetzes zeigt, folgt daraus nicht; 33 Einträge hat auch die Plattform Offenes Recht unabhängig gemeldet. -/
theorem frage_formal_belegt :
    (∀ b ∈ Befunde.Register.belegte, b.aussage) ∧ Befunde.Register.register.length = 41 ∧
    (Befunde.Register.register.filter (·.offenesRecht.isSome)).length = 33 :=
  ⟨Befunde.Register.register_belegt, Befunde.Register.register_laenge, Befunde.Register.register_offenes_recht.1⟩

open Grundlagen.Befund Grundlagen.Stufenbau in
/-- **Frage:** Zwei Kollisionsregeln (lex posterior und lex specialis) entscheiden dasselbe Normenpaar gegensätzlich. Ist das ein Widerspruch der Logik, aus dem sich alles beweisen ließe?
    **Antwort:** Nein. `Widerspruch` ist eine gewöhnliche Aussage über das Modell („es gibt ein Normenpaar, für das die eine Regel die erste, die andere die zweite Norm vorgehen lässt“), und der Satz hier beweist sie;
    daneben liefert lex superior für dasselbe Paar (gleiche Stufe) weiter ein eigenes Ergebnis, nämlich „offen“. Dass die Bibliothek als Ganzes widerspruchsfrei ist, beweist kein Satz in Lean; die Prüfung der
    Axiome (verify/Axioms.lean) sichert nur, dass keine eigenen Annahmen dazukommen. Was im Modell gilt, hängt davon ab, welche Vorrangregel zwischen den Kollisionsregeln gewählt wird
    (`Grundlagen.Stufenbau.metaregel_aendert_antwort`). -/
theorem frage_widerspruch_ist_kein_logischer :
    Widerspruch (Befunde.Register.kollisionsregel .posterior) (Befunde.Register.kollisionsregel .specialis)
      Befunde.Register.gegensatz ∧
    urteil spezBsp .superior allgemeinSpaet speziellFrueh = .offen := by
  refine ⟨Befunde.Register.befund_kollisionsregeln.1, ?_⟩
  exact regelkonflikt_posterior_specialis.2.2

/-! ## Zustellung durch Übersendung (§ 10 ZustG) -/

open ZustG.Uebersendung AVG.Fristen in
/-- **Frage:** Ein Bescheid wird an eine Partei im Ausland ohne inländische Abgabestelle durch Übersendung zugestellt (die Voraussetzungen des § 10 Abs 1 ZustG sind erfüllt, der Auftrag mit Hinweis ergangen, die
    Frist verstrichen). Der Zustelldienst bekommt den Bescheid am Sonntag, 29. November 2026. Gilt er am Sonntag, 13. Dezember 2026, als zugestellt?
    **Antwort:** Offen: Nach dem Wortlaut („zwei Wochen nach Übergabe an den Zustelldienst“) ja, am Sonntag, 13. Dezember; wendet man § 33 Abs 2 AVG sinngemäß an oder verschiebt man auf den nächsten Werktag (der
    Samstag ist Werktag; im Ergebnis wie § 903 Satz 3 ABGB sinngemäß, die Lesart von Offenes Recht), erst am Montag, 14. Dezember 2026. Eine Entscheidung dazu fand sich nicht; die Plattform Offenes Recht hat die Frage als Mehrdeutigkeit gemeldet (Befund 3). -/
theorem frage_sonntag_uebersendung :
    uebersendung .ohne kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 13) ∧
    uebersendung .avg33 kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 14) ∧
    uebersendung .sonntagFeiertag kalender2026 beispielLage (tagNr 2026 11 29) = .zugestellt (tagNr 2026 12 14) := by
  decide

open ZustG.Uebersendung in
/-- **Frage:** Die Partei im Ausland hat nach dem Auftrag der Behörde einen Zustellungsbevollmächtigten namhaft gemacht. Darf die Behörde ihr danach noch durch Übersendung ins Ausland zustellen?
    **Antwort:** Nein, nach § 10 Abs 2 Z 1 ZustG ist die Zustellung nach Abs 1 nicht mehr zulässig, sobald die Partei einen Zustellungsbevollmächtigten namhaft gemacht hat (im Modell, `ZustG.Uebersendung`; die
    Beispiellage ohne Bevollmächtigten ist zulässig). -/
theorem frage_bevollmaechtigter :
    uebersendungZulaessig { beispielLage with bevollmaechtigterNamhaft := true } = false ∧
    uebersendungZulaessig beispielLage = true := by
  decide

/-! ## Weitere Mehrdeutigkeiten: Ersatzfreiheitsstrafe, Erschwerungsgrund, öffentliche Bekanntmachung -/

open StGB.Ersatzfreiheitsstrafe in
/-- **Frage:** Eine Geldstrafe von drei Tagessätzen ist uneinbringlich. Wie lang ist die Ersatzfreiheitsstrafe, wenn ein Tag Ersatzfreiheitsstrafe zwei Tagessätzen entspricht (§ 19 Abs 3 StGB)?
    **Antwort:** Offen: Abgerundet ein Tag, aufgerundet zwei Tage. Bei einer geraden Zahl von Tagessätzen (auch bei den mindestens zwei, Abs 1) rechnen beide Lesarten gleich, bei jeder ungeraden Zahl weichen sie um genau einen Tag ab. Eine Entscheidung zur Rundung fand sich im RIS nicht;
    die Ersatzfreiheitsstrafe ist in Tagen festzusetzen (OGH RS0090380). Offenes Recht hat die Frage unabhängig gemeldet (Befund 5). -/
theorem frage_drei_tagessaetze :
    ersatzfreiheitsstrafe .ab 3 = some 1 ∧ ersatzfreiheitsstrafe .auf 3 = some 2 ∧
    ersatzfreiheitsstrafe .ab 4 = some 2 ∧ ersatzfreiheitsstrafe .auf 4 = some 2 := by
  decide

open StGB.Erschwerungsgruende in
/-- **Frage:** Gilt der Erschwerungsgrund des § 33 Abs 2 Z 6 StGB (Tat unter Einsatz oder Drohung mit einer Waffe) auch für eine nicht vorsätzliche Tat außerhalb der dort genannten Abschnitte, die unter Anwendung von Gewalt geschah?
    **Antwort:** Offen: Gehört „vorsätzliche“ nur zur ersten Alternative des Satzes, ja; gilt es auch für die „sonstige strafbare Handlung unter Anwendung von Gewalt“, nein. Für ein vorsätzliches Delikt gehen beide Lesarten gleich aus. Entstehungsgeschichte (beide
    früheren Absätze verlangten Vorsatz) und die Parallele des § 39a Abs 1 sprechen für die zweite Lesart; eine Entscheidung fand sich nicht (`StGB.Erschwerungsgruende`). Offenes Recht hat die Frage unabhängig gemeldet (Befund 7). -/
theorem frage_gewalttat_ohne_vorsatz :
    erschwerungsgrund .vorsatzNurAbschnitt ⟨false, false, true⟩ nurWaffe = true ∧
    erschwerungsgrund .vorsatzAuchSonstige ⟨false, false, true⟩ nurWaffe = false ∧
    erschwerungsgrund .vorsatzAuchSonstige ⟨false, true, true⟩ nurWaffe = true := by
  decide

open ZustG.OeffentlicheBekanntmachung AVG.Fristen in
/-- **Frage:** Ein Bescheid wird durch Kundmachung an der Amtstafel am Montag, 7. Dezember 2026, zugestellt (die Voraussetzungen des § 25 ZustG liegen vor, der Empfänger erscheint nicht). An welchem Tag gilt er als zugestellt?
    **Antwort:** Offen: am Montag, 21. Dezember 2026 (Tag des Fristendes) oder am Dienstag, 22. Dezember 2026 (Tag danach); der Wortlaut sagt nur, die Zustellung gelte als bewirkt, wenn zwei Wochen verstrichen sind. Eine Entscheidung fand sich im RIS nicht. Die vierwöchige Beschwerdefrist
    endet dann am 18. oder 19. Jänner 2027. Offenes Recht hat die Frage unabhängig gemeldet (Befund 8). -/
theorem frage_amtstafel :
    zustellung .amFristende beispielLage (tagNr 2026 12 7) = .zugestellt (tagNr 2026 12 21) ∧
    zustellung .amTagDanach beispielLage (tagNr 2026 12 7) = .zugestellt (tagNr 2026 12 22) ∧
    beschwerdefristEnde kalender2026 (zugestelltAm .amFristende (tagNr 2026 12 7)) = tagNr 2027 1 18 ∧
    beschwerdefristEnde kalender2026 (zugestelltAm .amTagDanach (tagNr 2026 12 7)) = tagNr 2027 1 19 := by
  decide

/-! ## Weitere Mehrdeutigkeiten: Bewährungshilfe, Mündelsicherheit, Uferbefestigung, Vorbehalt eines besseren Käufers, Kaution im Heim -/

open StGB.Bewaehrungshilfe in
/-- **Frage:** Ein Rechtsbrecher wird nach einer Verurteilung wegen eines Sexualdelikts (§ 50 Abs 2 Z 2a StGB) bedingt entlassen, die Prognose ist günstig. Darf das Gericht von der Bewährungshilfe absehen, weil der Satz nur „in den Fällen der Z 1 bis 2“ ein Absehen vorsieht?
    **Antwort:** Nein, nach der Rechtsprechung (OGH 11 Os 154/17g, Nichtigkeitsbeschwerde zur Wahrung des Gesetzes): Das Gesetz sieht ein Absehen nur in den Fällen der Z 1 und Z 2 vor, nicht bei Z 2a. Die zweite Lesart (der Satz reicht bis Z 2a) bleibt als Gegenprobe im Modell;
    keine echte Mehrdeutigkeit mehr. Offenes Recht hat die Frage als Befund 9 gemeldet (`StGB.Bewaehrungshilfe`). -/
theorem frage_bewaehrungshilfe_sexualdelikt :
    bewaehrungshilfe rechtsprechung .z2a .ja = .anzuordnen ∧ bewaehrungshilfe .bisZ2a .z2a .ja = .abzusehen ∧
    bewaehrungshilfe rechtsprechung .z1 .ja = .abzusehen := by
  decide

open ABGB.MuendelsichereLiegenschaften in
/-- **Frage:** Ist eine inländische Liegenschaft, die ausschließlich gewerblich genutzt wird und keinen Abbaubetrieb hat, nach § 219 Abs 1 ABGB (Vermögensverwaltung für das Kind) „geeignet“?
    **Antwort:** Offen: Verbindet „oder“ die beiden Ausschlussgründe als Alternativen, ist sie geeignet; verlangt man beide zugleich (kumulativ), ist sie nicht genannt. Für die kumulative Lesart spricht die Fassung bis 30. Juni 2001 („und“), die Erläuterungen zum Kindschaftsrechts-Änderungsgesetz 2001
    erwähnen die Änderung nicht; eine Entscheidung fand sich nicht (`ABGB.MuendelsichereLiegenschaften`). Offenes Recht hat die Frage unabhängig gemeldet (Befund 10). -/
theorem frage_gewerbehalle :
    eignung .alternativ ⟨true, false, true⟩ = .geeignet ∧ eignung .kumulativ ⟨true, false, true⟩ = .nichtGenannt ∧
    eignung .kumulativ ⟨true, false, true⟩ = eignungBis2001 ⟨true, false, true⟩ := by
  decide

open ABGB.Uferbefestigung in
/-- **Frage:** Braucht ein Grundbesitzer für die Befestigung seines Ufers an einem nicht schiffbaren Gewässer eine Erlaubnis nach § 413 ABGB („Überhaupt“ Anlagen, die ...)?
    **Antwort:** Nein: Nach OGH 1 Ob 31/79 (SZ 53/11) ist § 41 Abs 3 WRG eine Ergänzung des § 413 und lässt die Ufersicherung ohne Bewilligung zu; die Lesart „nur ähnliche Anlagen“ ist die der Rechtsprechung (Folgerung, kein wörtlicher Rechtssatz), keine echte Mehrdeutigkeit mehr.
    Auf Strecken mit Schiff- oder Floßfahrt gilt Abs 3 nicht (`ABGB.Uferbefestigung`). Offenes Recht hat die Frage als Befund 12 gemeldet. -/
theorem frage_uferbefestigung :
    erlaubnisNoetig .nurAehnliche .uferbefestigung = false ∧ erlaubnisNoetig .auchBefestigung .uferbefestigung = true ∧
    wrg41Abs3 .nichtSchiffbar = .ohneBewilligungBefugt ∧ wrg41Abs3 .schiffOderFloss = .nichtErfasst := by
  decide

open ABGB.BessererKaeufer in
/-- **Frage:** Ein Kaufstück wird unter dem Vorbehalt eines besseren Käufers übergeben, ohne dass eine Zeit ausdrücklich bestimmt wird; der Verkäufer setzt eine Frist bis 14. März 2027. Wie lange kann er einen besseren Käufer noch vorziehen (§ 1084 Satz 2 ABGB: „wird der bey dem Kaufe auf die Probe angenommene Zeitraum vermuthet“)?
    **Antwort:** Offen: Seit 1. Jänner 2007 nennt § 1082 ABGB keine gesetzliche Probezeit mehr, nur noch eine vom Verkäufer gesetzte angemessene Frist, und § 1084 wurde nicht angepasst. Gilt die gesetzte Frist (Lesart A), ist der 14. März 2027 der letzte Tag; läuft die Vermutung leer (Lesart B), ergibt sich aus § 1084 keine Zeit.
    Eine ausdrückliche Zeitbestimmung geht in beiden vor. Eine Entscheidung fand sich nicht, die Materialien zum HaRÄG nennen § 1084 nicht (`ABGB.BessererKaeufer`). Offenes Recht hat die Frage als Befund 14 gemeldet. -/
theorem frage_besserer_kaeufer_zeit :
    zeitende1084L .gesetzteFrist none (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 14⟩ ∧ zeitende1084L .leerlauf none (some ⟨2027, 3, 14⟩) = none ∧
    zeitende1084L .leerlauf (some ⟨2027, 3, 31⟩) (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 31⟩ := by
  decide

open KSchG.Heimvertrag in
/-- **Frage:** Wie hoch darf die Kaution eines Heimbewohners sein, dessen Entgelt von der Sozialhilfe getragen wird und dessen Monatsentgelt 200 Euro beträgt (§ 27g Abs 1 KSchG)?
    **Antwort:** Offen: Tritt der Betrag von 300 Euro an die Stelle des Monatsentgelts (Lesart B, Voreinstellung im Modell), sind 300 Euro zulässig; bleibt das Monatsentgelt Grenze und kommt 300 Euro hinzu (Lesart A), nur 200 Euro. Ab einem Monatsentgelt von 300 Euro
    sind beide gleich. Eine Entscheidung fand sich nicht; die Materialien nennen 300 Euro als Obergrenze, ohne zum Entgelt unter 300 Euro etwas zu sagen (`KSchG.Heimvertrag`). Offenes Recht hat die Frage als Befund 15 gemeldet. -/
theorem frage_kaution_sozialhilfe :
    kautionHoechstL .nurGrenze true 20000 = 30000 ∧ kautionHoechstL .monatsentgeltUndGrenze true 20000 = 20000 ∧
    kautionHoechstL .nurGrenze true 30000 = kautionHoechstL .monatsentgeltUndGrenze true 30000 := by
  decide

end AustrianLawLean.Fragen.Befunde
