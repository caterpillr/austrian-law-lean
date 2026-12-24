import AustrianLawLean.RAO.Haftpflicht
import AustrianLawLean.RAO.Honorar
import AustrianLawLean.RAO.Fassung2028
import AustrianLawLean.NO.Disziplinar
import AustrianLawLean.NO.Befangenheit
import AustrianLawLean.NO.GeldwaescheSorgfalt
import AustrianLawLean.NO.NotariatsaktAufnahme
import AustrianLawLean.NO.PolitischExponiert
import AustrianLawLean.NO.VollstreckbarerNotariatsakt
import AustrianLawLean.NO.Bekanntmachung
import AustrianLawLean.NO.NotariatsaktOnline
import AustrianLawLean.NO.NotariatsaktSprache
import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.NO.Register
import AustrianLawLean.NO.Substitutenbestellung
import AustrianLawLean.NO.SubstitutWirkung
import AustrianLawLean.NO.Kammeraufgaben
import AustrianLawLean.NO.Herausgabe
import AustrianLawLean.NO.Uebernahme
import AustrianLawLean.NO.Aktenuebernahme
import AustrianLawLean.NO.Revision
import AustrianLawLean.NO.Standesverfahren
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.WTBG.Disziplinar

/-!
# Fragen: Rechtsanwälte, Notare und Wirtschaftstreuhänder

Beispielfragen an die Module von AP 157 (Rechtsanwaltsordnung, Notariatsordnung, Wirtschaftstreuhandberufsgesetz 2017). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Stand ist der 9. Dezember 2026, bei den dreizehn Notariatsfragen am Ende der 24. Dezember 2026.
Eine Frage betrifft die zum 1. Jänner 2028 kundgemachte Fassung der RAO und stellt beide Fassungen gegenüber. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Einundzwanzig Fragen: Quota litis, Mindestsumme der Rechtsanwalts-GmbH, Fassung 2028, Ersatzuntersagung bei 25 000 Euro, Notar und 3 600 Euro, Exekution aus dem Notariatsakt, Vertretung durch den Notar, Verwandtschaft mit dem Notar, Ablehnung eines Auftrags, Ausweis und Herkunft des Geldes, Notariatsakt per Video, Notar bei wenig Deutsch, Zugang einer Erklärung beweisen, Testament beim Notar zu Lebzeiten, zweite Ausfertigung, Geld beim Notar, Testament im Register, Notar krank oder gestorben, Rechnung des Notars, Notar im Ruhestand, Beschwerde über einen Notar | `frage_quota_litis`, `frage_gmbh_summe`, `frage_mitteilung_2028`, `frage_ersatzuntersagung_25000`, `frage_notar_3600`, `frage_exekution_notariatsakt`, `frage_notar_vor_gericht`, `frage_notar_verwandt`, `frage_notar_ablehnen`, `frage_notar_ausweis`, `frage_notar_video`, `frage_notar_deutsch`, `frage_notar_zugang`, `frage_notar_testament_einsicht`, `frage_notar_zweite_ausfertigung`, `frage_notar_geld`, `frage_testament_register`, `frage_notar_ausfall`, `frage_notar_rechnung`, `frage_notar_ruhestand`, `frage_notar_beschwerde`

namespace AustrianLawLean.Fragen.Rechtsberufe

/-! ## Rechtsanwälte: Honorar, Haftpflichtversicherung, Fassung ab 2028 -/

open RAO.Honorar in
/-- **Frage:** Ich bin Rechtsanwalt und habe mit meiner Mandantin vereinbart, dass ich 25 % des ihr zugesprochenen Betrags als Honorar erhalte. Es werden 40 000 Euro zugesprochen; mein Tarifhonorar wäre 6 500 Euro. Kann ich die vereinbarten 10 000 Euro fordern?
    **Antwort:** Nein, die Vereinbarung eines Anteils am Zuerkannten ist die verbotene Quota litis (§ 879 Abs 2 Z 2 ABGB, § 16 RAO) und nichtig (ein bloßes Erfolgshonorar ist dagegen nicht schon deshalb verboten); nach dem Modell (Anwendung von OGH RS0038729) gebührt nur der Tarif, hier 6 500 Euro.
    Eine Vereinbarung nach Zeit oder ein Pauschalhonorar wäre dagegen nach § 16 Abs 1 RAO frei vereinbar gewesen; ob sie sittenwidrig ist, bleibt davon unberührt. -/
theorem frage_quota_litis :
    beurteile .anteilAmZuerkannten = .quotaLitisVerboten ∧ anspruchCent .anteilAmZuerkannten 1000000 650000 = some 650000 ∧
    beurteile .zeitOderPauschale = .freiVereinbar := by
  decide

open RAO.Haftpflicht in
/-- **Frage:** Meine Rechtsanwalts-GmbH hat eine Berufshaftpflichtversicherung mit einer Versicherungssumme von 1 000 000 Euro je Versicherungsfall. Genügt das für die Gesellschaft?
    **Antwort:** Nein, für die Rechtsanwalts-GmbH muss die Versicherungssumme mindestens 2 400 000 Euro betragen (§ 21a Abs 4 RAO), das Sechsfache der 400 000 Euro des Einzelanwalts. Für einen Einzelanwalt würden 1 000 000 Euro genügen. Tritt ein Schaden von 2 000 000 Euro ein,
    haften die Gesellschafter nach der Lesart des Modells persönlich für den Teil bis zur Mindestsumme, der nicht gedeckt ist, hier 1 000 000 Euro (Abs 4 Satz 2). Eine Untersagung der Ausübung kommt erst in Betracht, wenn der Ausschuss zum Nachweis aufgefordert hat und die Versicherung nicht aufrechterhalten ist. -/
theorem frage_gmbh_summe :
    genuegt .kapitalgesellschaft 100000000 = false ∧ genuegt .einzelanwaltOderPartnerschaft 100000000 = true ∧
    persoenlicheHaftung .kapitalgesellschaft 100000000 200000000 = 100000000 ∧
    folge false false false = .keine ∧ folge false false true = .ausuebungUntersagen := by
  decide

open RAO.Fassung2028 in
/-- **Frage:** Meine Berechtigung zur Rechtsanwaltschaft ruht ab dem 10. Jänner 2028, und meine Rechtsanwaltskammer verständigt davon am 12. Jänner 2028. Muss die Rechtsanwaltskammer das auch der Versorgungseinrichtung der österreichischen Rechtsanwaltschaft mitteilen?
    **Antwort:** Ja, nach der Fassung des § 21 Abs 3 RAO ab 1. Jänner 2028 (kundgemacht, nicht die geltende) hat die Rechtsanwaltskammer das Ruhen unverzüglich dem Österreichischen Rechtsanwaltskammertag und der Versorgungseinrichtung mitzuteilen; die Pflicht trifft die Kammer, nicht die Rechtsanwältin oder den Rechtsanwalt.
    Nach der Fassung bis 31. Dezember 2027 war nur der Rechtsanwaltskammertag zu verständigen. Am 12. Jänner 2028 gilt die Fassung ab 2028 (`fassungAm`). -/
theorem frage_mitteilung_2028 :
    fassungAm ⟨2028, 1, 12⟩ = .ab2028 ∧ Stelle.versorgungseinrichtung ∈ mitteilungsempfaenger .ab2028 ∧
    Stelle.versorgungseinrichtung ∉ mitteilungsempfaenger .bis2027 := by
  decide

/-! ## Wirtschaftstreuhänder und Notare: Strafen -/

open WTBG.Disziplinar in
/-- **Frage:** Gegen mich wurde wegen eines Berufsvergehens mit schwerem Schaden eine Geldbuße von genau 25 000 Euro verhängt, ersatzweise soll die Untersagung der selbständigen Berufsausübung festgesetzt werden. Sind dafür drei Monate festzusetzen?
    **Antwort:** Nein, drei Monate sieht § 127 Abs 3 WTBG 2017 nur für Geldbußen „über 25 000 Euro“ vor; für genau 25 000 Euro regelt das Gesetz keine Dauer (die Stufe davor endet bei „unter 25 000 Euro“): eine Lücke, das Modell nimmt keine an. Bei 24 999,99 Euro wären es zwei Monate,
    bei 25 000,01 Euro drei Monate. Wer die Geldbuße bei 22 000 Euro bemisst, erhält bei Uneinbringlichkeit zwei Monate. -/
theorem frage_ersatzuntersagung_25000 :
    ersatzuntersagung 2500000 = .nichtGeregelt ∧ festsetzung true 2500000 3 true = .nichtGeregelt ∧
    ersatzuntersagung 2499999 = .monate 2 ∧ ersatzuntersagung 2500001 = .monate 3 ∧ ersatzuntersagung 2200000 = .monate 2 := by
  decide

open NO.Disziplinar in
/-- **Frage:** Ich bin Notar und habe fahrlässig eine Berufspflicht verletzt; der Schaden, zu dem die Verletzung geeignet war, beträgt genau 3 600 Euro. Ich bin bisher nicht bestraft worden. Begehe ich ein Disziplinarvergehen?
    **Antwort:** Nein, nach § 156 Abs 1 Z 3 NO muss die Verletzung geeignet sein, einen 3 600 Euro *übersteigenden* Schaden herbeizuführen; genau 3 600 Euro genügen nicht. Es bleibt bei der Ordnungswidrigkeit (§ 156 Abs 2), die die Notariatskammer mit Mahnung, Rüge oder Rüge mit Geldbuße
    bis 10 000 Euro ahndet. Bei 3 600,01 Euro wäre es ein Disziplinarvergehen (Geldbuße bis 50 000 Euro, Suspension höchstens ein Jahr, Entsetzung). Ist das Verschulden geringfügig und die Folge unbedeutend, ist nach § 155 Abs 3 NO sogar von einer Strafe abzusehen. -/
theorem frage_notar_3600 :
    beurteile ⟨true, false, false, false, true, 360000, false, false⟩ [] ⟨2027, 1, 1⟩ = .ordnungswidrigkeit ∧
    beurteile ⟨true, false, false, false, true, 360001, false, false⟩ [] ⟨2027, 1, 1⟩ = .disziplinarvergehen ∧
    beurteile ⟨true, false, false, false, true, 360001, true, true⟩ [] ⟨2027, 1, 1⟩ = .absehen := by
  decide

/-! ## Notare: Exekution und Vertretung -/

open NO.VollstreckbarerNotariatsakt EO.Bewilligung7 Grundlagen.Fristende ZPO.UebergangRegel in
/-- **Frage:** In einem Notariatsakt steht, dass ich meiner Bekannten 10 000 Euro bis Ende Juni zahle. Kann sie ohne Klage auf meine Sachen greifen lassen (Exekution führen)?
    **Antwort:** Ja, wenn der Notariatsakt alles Nötige enthält: wer wem warum was, wie viel und bis wann schuldet, und Ihre Erklärung, dass sofort vollstreckt werden darf. Diese Erklärung kann auch in einem eigenen Notariatsakt stehen;
    ob Ihre Bekannte zustimmt, ist egal. Außerdem muss man sich über die Sache einigen dürfen (§ 3 NO). Fehlt etwas davon, braucht sie zuerst ein Urteil oder einen anderen Titel. Vor dem Ende Juni geht noch nichts, weil das Geld erst dann fällig ist (§ 7 Abs 2 EO).
    Danach stellt Ihre Bekannte beim Gericht einen Antrag auf Exekution. Haben Sie schon bezahlt, wehren Sie sich mit einer Klage (§ 35 EO); ist der Notariatsakt selbst fehlerhaft, können Sie auch das einklagen (§ 4 NO). -/
theorem frage_exekution_notariatsakt :
    exekutionsfaehig3 ⟨2026, 3, 1⟩ vollstaendigerAkt = some .ja ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with unterwerfungErklaert := .nein } = some .nein ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with zeit := .nein } = some .nein ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with unterwerfungOrt := .gesondertemNotariatsakt } = some .ja ∧
    zeitpunkt7 kalender2026 (.faelligAm (kt 2026 6 30)) (kt 2026 6 15) = some .ausgeschlossen := by
  decide

open NO.Wirkungskreis ZPO.Verfahrensgang in
/-- **Frage:** Kann mich ein Notar in Österreich vor Gericht vertreten?
    **Antwort:** Teilweise. Bei Verwaltungsbehörden und Verwaltungsgerichten ja. In Verfahren ohne Kläger und Beklagten (etwa beim Nachlass oder im Grundbuch) und bei der Zwangsvollstreckung ebenfalls, außer das Gesetz lässt dort nur Rechtsanwälte zu.
    Wenn Sie klagen oder verklagt werden, darf er das nach § 5 der Notariatsordnung in der Regel nicht. Ausnahme: An seinem Ort gibt es weniger als zwei Rechtsanwälte, und es geht vor dem Bezirksgericht, das ihn auch mit eigenen Aufgaben betraut (als Gerichtskommissär).
    In Strafsachen darf er vor dem Bezirksgericht verteidigen. Bis 5 000 Euro Streitwert besteht vor dem Bezirksgericht in der Regel kein Zwang zum Anwalt (§ 27 der Zivilprozessordnung); ob der Notar Sie dort trotzdem vertreten darf, ist hier nicht geprüft. -/
theorem frage_notar_vor_gericht :
    befugnisVertretung5 ⟨2026, 12, 24⟩ .verwaltungsgericht .nein beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .ausserstreitGericht .nein beispielSitz = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .exekutionGericht .ja beispielSitz = some .ausgeschlossen ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .zivilprozess .nein beispielSitz = some .nichtGeregelt ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ .zivilprozess .nein { beispielSitz with rechtsanwaelte := 1 } = some .besteht ∧
    befugnisVertretung5 ⟨2026, 12, 24⟩ (.strafgericht true) .nein beispielSitz = some .besteht ∧
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 500000 } = false := by
  decide

/-! ## Notare: Befangenheit, Ablehnung, Ausweis -/

open NO.Befangenheit in
/-- **Frage:** Darf ein Notar den Vertrag machen, wenn er mit der Gegenseite verwandt ist?
    **Antwort:** Das hängt von der Nähe ab (§ 33 Notariatsordnung). Ist die Person in gerader Linie mit ihm verwandt oder verschwägert (Eltern, Kinder, Enkel, Schwiegereltern, Schwiegerkinder), ist sie sein Ehegatte, eingetragener Partner oder Lebensgefährte, oder ist er selbst betroffen, darf er den Akt nicht aufnehmen.
    Ein trotzdem aufgenommener Akt hat nicht die Kraft einer öffentlichen Urkunde: Verlangt das Gesetz für Ihr Geschäft einen Notariatsakt, ist es dann unwirksam (so der OGH zu einem Pflichtteilsverzicht, 4 Ob 157/11h). Bei Schwägern und Schwägerinnen (zweiter Grad) muss er offenlegen und fragen. Bei Geschwistern und bis zum dritten Grad der Seitenlinie (etwa Onkel oder Neffe) muss er das offenlegen und Sie fragen, ob Sie trotzdem wollen. Sind Sie einverstanden
    und wird beides im Akt vermerkt, darf er handeln. Ein Cousin (vierter Grad) ist nicht erfasst. Angenommen ist: Die Verwandtschaft besteht heute, und es ist nur diese Beziehung zu prüfen.
    **Was Sie tun können:** Fragen Sie vorher nach der Verwandtschaft und verlangen Sie, dass der Hinweis im Akt steht. Sonst wählen Sie einen anderen Notar. -/
theorem frage_notar_verwandt :
    befangenheit33 ⟨2026, 12, 24⟩ .notar ⟨.verwandt (1, 0), true⟩ ⟨.keine, true⟩ [] [] = some .verbot ∧ urkundeOhneKraft33 .verbot = .besteht ∧
    befangenheit33 ⟨2026, 12, 24⟩ .notar ⟨.verschwaegert (1, 0), true⟩ ⟨.keine, true⟩ [] [] = some .verbot ∧ befangenheit33 ⟨2026, 12, 24⟩ .notar ⟨.verschwaegert (1, 1), true⟩ ⟨.keine, true⟩ [] [] = some .offenlegung ∧
    befangenheit33 ⟨2026, 12, 24⟩ .notar ⟨.verwandt (1, 1), true⟩ ⟨.keine, true⟩ [] [] = some .offenlegung ∧ befangenheit33 ⟨2026, 12, 24⟩ .notar ⟨.verwandt (2, 2), true⟩ ⟨.keine, true⟩ [] [] = some .nichtErfasst ∧
    handelnErlaubt33 musterOffenlegung33 = .nichtGeregelt ∧ handelnErlaubt33 { musterOffenlegung33 with zugestimmt := false } = .ausgeschlossen := by
  decide

open NO.Befangenheit in
/-- **Frage:** Darf ein Notar einen Auftrag ablehnen?
    **Antwort:** Nur mit gesetzlichem Grund. Ohne Hindernis darf er eine Amtshandlung nicht verweigern (§ 35 Notariatsordnung). Er muss ablehnen, wenn das Geschäft verboten ist, wenn ein begründeter Verdacht auf ein Scheingeschäft, eine Gesetzesumgehung
    oder die Benachteiligung eines Dritten besteht oder wenn er weiß oder annehmen muss, dass eine Partei das Geschäft nicht abschließen kann (§ 34). Angenommen ist: Es gibt keinen Grund aus Verwandtschaft oder fehlendem Ausweis.
    **Was Sie tun können:** Verlangen Sie die Gründe schriftlich. Sie können sich bei der Notariatskammer beschweren (§ 35 Abs 2). -/
theorem frage_notar_ablehnen :
    entscheidung35 musterAnfrage35 = .darfNichtVerweigern ∧ entscheidung35 { musterAnfrage35 with gegruendeterVerdacht := .ja } = .mussAblehnen ∧
    entscheidung35 { musterAnfrage35 with verbotenesGeschaeft := .ja } = .mussAblehnen ∧ entscheidung35 { musterAnfrage35 with parteiUnfaehig := .ja } = .mussAblehnen ∧
    beschwerde35 true true = ⟨.besteht, .besteht⟩ := by
  decide

open NO.GeldwaescheSorgfalt NO.PolitischExponiert in
/-- **Frage:** Warum muss ich beim Notar einen Ausweis zeigen und die Herkunft des Geldes erklären?
    **Antwort:** Wegen der Regeln gegen Geldwäscherei (§§ 36a bis 36f Notariatsordnung). Beim Kauf und beim Verkauf von Grundstücken oder Unternehmen, bei der Verwaltung von Vermögen und bei Gründung oder Führung von Gesellschaften muss der Notar Ihre Identität feststellen,
    bevor er den Auftrag annimmt, wenn er laufend für Sie tätig wird, und vor einem einzelnen Geschäft ab 15 000 Euro; bei Verdacht auch darunter. Errichtet er einen Notariatsakt und kennt er Sie nicht persönlich, muss Ihre Identität unabhängig vom Betrag bestätigt werden (§ 55). Nach der Herkunft des Geldes fragt er bei Bedarf im Rahmen der laufenden Überwachung,
    und immer, wenn Sie oder der wirtschaftliche Eigentümer eine politisch exponierte Person sind (etwa ein Regierungsmitglied, auch nahe Angehörige).
    **Was Sie tun können:** Bringen Sie einen amtlichen Lichtbildausweis und Belege zur Herkunft des Geldes mit. Weigern Sie sich absichtlich, darf er nicht weitermachen und muss eine Meldung prüfen. Angenommen ist: ein Geschäft ab 15 000 Euro, kein Fall reiner Rechtsberatung. -/
theorem frage_notar_ausweis :
    anlaesse36b ⟨2026, 12, 24⟩ ⟨true, none, false, false, false⟩ = some [.vorAnnahmeDesAuftrags] ∧ anlaesse36b ⟨2026, 12, 24⟩ ⟨false, some [1500000], false, false, false⟩ = some [.vorDurchfuehrung] ∧
    NO.NotariatsaktAufnahme.identitaetBestaetigt55 ⟨2026, 12, 24⟩ .lichtbildausweis = some .ja ∧
    pflichten36f ⟨2026, 12, 24⟩ .amtsinhaber ⟨2026, 12, 24⟩ = some ⟨.ja, .ja⟩ ∧ pflichten36f ⟨2026, 12, 24⟩ (.familieOderNahestehend .amtsinhaber) ⟨2026, 12, 24⟩ = some ⟨.ja, .ja⟩ ∧
    abbruch36b false true false false = ⟨.besteht, .besteht, .nichtGeregelt, .besteht⟩ := by
  decide

/-! ## Notare: Video, Sprache, Nachweis -/

open NO.NotariatsaktOnline in
/-- **Frage:** Geht ein Notariatsakt auch per Video, ohne dass ich in die Kanzlei komme?
    **Antwort:** Ja, für die meisten Geschäfte (§ 69b Notariatsordnung). Sie weisen sich in einer Videoidentifikation mit einem amtlichen Lichtbildausweis oder mit einem elektronischen Ausweis aus, alle sind durchgehend mit Bild und Ton verbunden, und Sie unterschreiben elektronisch.
    Bricht die Verbindung ab, wartet der Notar, bis sie wieder steht. Nicht per Video geht ein Testament oder ein Erbvertrag (§ 70): dafür müssen Sie persönlich kommen.
    Angenommen ist: Die Technik ist verfügbar, und der Notar kann Ihre Identität sicher prüfen und seine Sorgfaltspflichten erfüllen. Stand: 24. Dezember 2026.
    **Was Sie tun können:** Fragen Sie vorab, welches Verfahren die Kanzlei verwendet, und halten Sie Ausweis und elektronische Signatur bereit. -/
theorem frage_notar_video :
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft musterVideo = some .besteht ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .letztwilligeAnordnung musterVideo = some .ausgeschlossen ∧
    videoNotariatsakt69b ⟨2026, 12, 24⟩ .rechtsgeschaeft { musterVideo with verbindungUnunterbrochen := false } = some .ausgeschlossen ∧
    unterbrechung69b ⟨2026, 12, 24⟩ false = some .innehalten := by
  decide

open NO.NotariatsaktSprache in
/-- **Frage:** Ich kann nur wenig Deutsch. Kann ich trotzdem beim Notar unterschreiben?
    **Antwort:** Ja. Verstehen Sie die Sprache des Akts nicht gut genug, zieht der Notar einen Dolmetscher bei (§ 63 Notariatsordnung). Ohne Dolmetscher geht es, wenn der Notar selbst Ihre Sprache kann, die Zeugen oder ein zweiter Notar sie ebenfalls verstehen und der Leiter der Amtshandlung eine geprüfte Sprachqualifikation hat.
    Wenn alle Parteien es ausdrücklich verlangen und der Notar dafür qualifiziert ist, kann der Akt auch gleich in Ihrer Sprache aufgenommen werden (§ 62). Angenommen ist: Sie können hören und sprechen; für gehörlose oder blinde Menschen gelten weitere Regeln. Stand: 24. Dezember 2026.
    **Was Sie tun können:** Sagen Sie beim ersten Kontakt, welche Sprache Sie brauchen, damit rechtzeitig ein Dolmetscher da ist, und lassen Sie sich den Entwurf übersetzen. -/
theorem frage_notar_deutsch :
    dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein { musterVerzicht63 with notarKundig := false } = some .ja ∧
    dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein musterVerzicht63 = some .nein ∧
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true gerichtsdolmetsch true = some .besteht ∧
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true keineQualifikation true = some .ausgeschlossen := by
  decide

open NO.Bekanntmachung in
/-- **Frage:** Wie beweise ich, dass jemand meine Erklärung wirklich bekommen hat?
    **Antwort:** Sie können sie durch einen Notar bekannt geben lassen (§§ 83 bis 86a Notariatsordnung). Der Notar liest die Erklärung der anderen Person vor oder stellt sie ihr zu und beurkundet das; hält er die Regeln ein, gilt das als Nachweis der Bekanntmachung.
    Trifft er niemanden an oder wird er abgewiesen, hält er das fest und schickt die Erklärung eingeschrieben mit Rückschein oder über das Gericht. Ob ein bloßer Einschreibebrief ohne Notar genügt, regelt die Notariatsordnung nicht. Die Antwort der anderen Person steht nur dann im Protokoll, wenn sie das will und unterschreibt; setzt Ihre Erklärung eine Frist für ein Recht, das nur beim Notar ausgeübt werden kann, hält er nach Fristablauf in jedem Fall fest, ob und was geantwortet wurde.
    Der Nachweis der Bekanntmachung beweist nicht in jedem Fall, dass die Erklärung auch im Rechtssinn zugegangen ist. Stand: 24. Dezember 2026.
    **Was Sie tun können:** Bringen Sie dem Notar den Text der Erklärung und die Anschrift der anderen Person. Gibt es eine Frist, gehen Sie früh genug hin. -/
theorem frage_notar_zugang :
    bekanntmachungNachweis86a ⟨2026, 12, 24⟩ .ja = some .besteht ∧ bekanntmachungNachweis86a ⟨2026, 12, 24⟩ .nein = some .nichtGeregelt ∧
    ersatzweg85 ⟨2026, 12, 24⟩ .nichtAnzutreffen false = some ⟨true, .besteht, .besteht⟩ ∧
    antwortAufnehmen83 ⟨2026, 12, 24⟩ true false = some .ausgeschlossen ∧
    offeneAufgaben835 ⟨2026, 12, 24⟩ ⟨true, true, true⟩ [.hinweisMitVermerk, .identitaetAngeben] = some [.fortsetzungNachFristablauf] := by
  decide

/-! ## Notare: Amtsende und Beschwerde -/

open NO.Aktenuebernahme in
/-- **Frage:** Mein Notar ist im Ruhestand. Wo sind jetzt meine notariellen Urkunden und mein Testament?
    **Antwort:** Urkunden, Register, Bücher sowie Testamente und andere Urkunden zum Erbrecht übernimmt zuerst der Notariatssubstitut und dann der Amtsnachfolger, bei
    Auflassung der Stelle die Notare, die die Kammer bestimmt (§ 146 Abs 1 NO); bei Testamenten und Erbrechtsurkunden kann eine abweichende Vereinbarung vorgehen.
    Wer übernimmt, muss Ihnen Ausfertigungen, Abschriften und Einsicht geben (§ 146 Abs 2). Ist noch niemand im Amt, ermöglicht Ihnen die Österreichische
    Notariatskammer den Zugang zu den im Urkundenarchiv gespeicherten Urkunden. Sehr alte Urkunden können auch in einem Archiv liegen (§ 110a NO). Stand:
    24. Dezember 2026.
    **Was Sie tun können:** Fragen Sie bei der Notariatskammer, wer die Akten übernommen hat. -/
theorem frage_notar_ruhestand :
    uebernehmer146 ⟨2026, 12, 24⟩ ⟨true, .amtsakten, false, false, false, true⟩ = some (some .substitut) ∧
    uebernehmer146 ⟨2026, 12, 24⟩ ⟨true, .amtsakten, false, false, true, false⟩ = some (some .amtsnachfolger) ∧
    uebernehmer146 ⟨2026, 12, 24⟩ ⟨true, .amtsakten, false, true, true, false⟩ = some (some .bestimmteNotare) ∧
    uebernehmer146 ⟨2026, 12, 24⟩ ⟨true, .erbsachen, true, false, true, false⟩ = some (some .nachVereinbarung) ∧
    verwahrnis147 ⟨2026, 12, 24⟩ false = some .gerichtserlag ∧
    zugang146 ⟨2026, 12, 24⟩ false = some .parteien := by
  decide

open NO.Revision NO.Standesverfahren in
/-- **Frage:** Ich will mich über einen Notar beschweren. Wohin, und was passiert dann?
    **Antwort:** Wenden Sie sich an die Notariatskammer, die die Notare zunächst beaufsichtigt (§ 153 Abs 2 NO); über Ordnungswidrigkeiten entscheidet sie selbst,
    über Disziplinarvergehen das Oberlandesgericht (§ 157 Abs 1). Geld bringt Ihnen das Verfahren nicht: Geldbußen gehen an das Notariatskollegium (§ 159 Abs 2),
    Schadenersatz müssten Sie gesondert verlangen. Akteneinsicht nennt das Gesetz für den Beschuldigten und seinen Verteidiger (§ 163 Abs 2), und die Kammer darf den
    Ausgang in der Regel nicht öffentlich mitteilen (§ 165 Abs 2a). Stand: 24. Dezember 2026.
    **Was Sie tun können:** Schreiben Sie der Kammer auf, was wann geschehen ist, und legen Sie Ihre Belege bei. -/
theorem frage_notar_beschwerde :
    aufsicht153 ⟨2026, 12, 24⟩ .wirkenUndVerhalten = some .notariatskammern ∧
    zulaessig161 ⟨2026, 12, 24⟩ .beschuldigung .einleitungEntscheiden .nein false .nein = some .besteht ∧
    zustaendig157 ⟨2026, 12, 24⟩ .ordnungswidrigkeit false false = some .notariatskammer ∧
    zustaendig157 ⟨2026, 12, 24⟩ .disziplinarvergehen false false = some .disziplinargericht ∧
    akteneinsicht163 ⟨2026, 12, 24⟩ true .nein = some .gewaehren ∧
    mitteilung165 ⟨2026, 12, 24⟩ false true false false = some .ausgeschlossen := by
  decide

/-! ## Notare: Testament, Ausfertigungen, Geld -/

open NO.Herausgabe AussStrG.Nachlasssicherung in
/-- **Frage:** Ich habe mein Testament beim Notar als Notariatsakt gemacht. Kann meine Schwester zu meinen Lebzeiten hineinschauen oder eine Kopie bekommen?
    **Antwort:** Eine Kopie bekommt sie nicht, solange Sie leben, und ohne Ihre Zustimmung und ohne eigenes rechtliches Interesse darf sie auch nicht hineinschauen (§§ 95, 96 Notariatsordnung; angenommen ist, dass sie am Testament nicht beteiligt ist).
    Hat sie ein solches Interesse, ist die Einsicht im Gesetz nicht klar geregelt; bei Bedenken lehnt der Notar jedenfalls ab. Nach Ihrem Tod läuft alles über das Verlassenschaftsverfahren: Der Gerichtskommissär übernimmt das Testament und stellt den Parteien und den gesetzlichen Erben Abschriften zu (§ 152 Außerstreitgesetz). Stand: 24. Dezember 2026.
    **Was Sie tun können:** Soll jemand schon jetzt für Sie eine Kopie holen, braucht er eine beglaubigte Vollmacht von Ihnen, die dieses Testament nennt. -/
theorem frage_notar_testament_einsicht :
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift lebend (dritter .ja .nein) = some .ausgeschlossen ∧
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht lebend (dritter .nein .nein) = some .ausgeschlossen ∧
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht lebend (dritter .ja .nein) = some .offen ∧
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einsicht lebend (dritter .ja .ja) = some .ausgeschlossen ∧
    herausgabe ⟨2026, 12, 24⟩ .notariatsaktLetztwillig .einfacheAbschrift lebend { niemand with machthaberMitSpezialvollmacht := true }
      = some .besteht ∧
    abschriftZuzustellen .gesetzlicherErbeNachAktenlage = .besteht := by
  decide

open NO.Herausgabe in
/-- **Frage:** Ich habe beim Notar einen Vertrag unterschrieben und brauche noch eine Ausfertigung. Muss er sie mir geben?
    **Antwort:** Das gilt nur, wenn der Vertrag ein Notariatsakt ist; hat der Notar bloß Ihre Unterschrift beglaubigt, gibt es keine Ausfertigungen. Beim Notariatsakt bekommen Sie als Vertragspartei Ausfertigungen auch wiederholt (§ 93 Notariatsordnung), wenn im Akt nichts anderes steht.
    Ist ihre Zahl im Akt beschränkt, gibt es eine weitere nur mit Zustimmung der Beteiligten, gegen Rückgabe einer beschädigten oder nach Kraftloserklärung einer verlorenen Ausfertigung oder auf gerichtlichen Auftrag. Stand: 24. Dezember 2026.
    **Was Sie tun können:** Verlangen Sie die Ausfertigung in der Kanzlei. Kleine Stücke bis drei Bogen muss der Notar ohne Verzug und längstens binnen drei Tagen besorgen (§ 103); bei Verzögerung können Sie sich an die Notariatskammer wenden. -/
theorem frage_notar_zweite_ausfertigung :
    herausgabe ⟨2026, 12, 24⟩ .notariatsakt .ausfertigung lebend partei = some .besteht ∧
    weitereAusfertigung93 ⟨2026, 12, 24⟩ false ⟨false, false, false⟩ = some .besteht ∧
    weitereAusfertigung93 ⟨2026, 12, 24⟩ true ⟨false, false, false⟩ = some .ausgeschlossen ∧
    weitereAusfertigung93 ⟨2026, 12, 24⟩ true ⟨false, false, true⟩ = some .besteht := by
  decide

open NO.Uebernahme in
/-- **Frage:** Ich habe dem Notar beim Vertrag Geld für die Verkäuferin gegeben. Wie lange darf er es behalten?
    **Antwort:** Beim Kaufpreis läuft die Zahlung meist über eine Treuhandschaft: Dann zahlt der Notar so aus, wie es im schriftlichen Treuhandauftrag steht (§ 109a Notariatsordnung).
    Verwahrt er das Geld ohne Treuhandschaft aus Anlass des Vertrags, hat er höchstens 14 Tage, wenn Sie nichts anderes bestimmt haben (§ 108); endet die Frist an einem Samstag, Sonntag oder Feiertag, hat er bis zum nächsten Werktag Zeit.
    Kann er nicht auszahlen, muss er das Geld danach sofort an Sie zurückschicken oder bei Gericht hinterlegen. Stand: 24. Dezember 2026.
    **Was Sie tun können:** Bewahren Sie Treuhandauftrag oder Empfangsschein auf und fragen Sie nach der Auszahlung; bleibt sie aus, wenden Sie sich an die Notariatskammer. -/
theorem frage_notar_geld :
    ausfolgungRechtzeitig108 ⟨2026, 12, 1⟩ none ⟨2026, 12, 15⟩ = some .ja ∧
    ausfolgungRechtzeitig108 ⟨2026, 12, 1⟩ none ⟨2026, 12, 16⟩ = some .nein ∧
    ausfolgungRechtzeitig108 ⟨2026, 11, 28⟩ none ⟨2026, 12, 14⟩ = some .ja ∧
    ruecksendungOderErlag108 ⟨2026, 12, 1⟩ none ⟨2026, 12, 16⟩ false = some .besteht := by
  decide

/-! ## Notare: Testamentsregister, Ausfall, Rechnung -/

open NO.Register in
/-- **Frage:** Muss mein Testament ins Testamentsregister, und gilt es auch ohne Eintrag?
    **Antwort:** Sie selbst müssen nichts melden. Liegt Ihr Testament bei einem Gericht oder Notar, muss dieses es an das Österreichische Zentrale Testamentsregister melden; ein Rechtsanwalt darf es melden, muss aber nicht (§ 140c Abs 2 Notariatsordnung). Ein Testament, das zu Hause liegt, ist damit nicht erfasst.
    Ob ein Testament gültig ist, hängt an seiner Form (§§ 577 ff ABGB); die dort gelesenen Formvorschriften verlangen keine Registrierung. Die Registrierung macht umgekehrt ein formwidriges Testament nicht gültig. Auskunft aus dem Register bekommen nach dem Gesetz das Verlassenschaftsgericht und der Notar als Gerichtskommissär in Ihrer Verlassenschaft, Ihre Erben nicht direkt; über Registrierungen, die Sie selbst betreffen, bekommen Sie nach den Richtlinien des Registers Auskunft, wenn Sie Ihre Identität nachweisen (OGH 6 Ob 147/24x). Stand: 24. Dezember 2026.
    **Was Sie tun können:** Lassen Sie das Testament bei einem Notar oder Rechtsanwalt verwahren und fragen Sie, ob er es registriert; dann wird es nach Ihrem Tod eher gefunden. -/
theorem frage_testament_register :
    meldepflicht140c ⟨2026, 12, 24⟩ .notar = some true ∧ meldepflicht140c ⟨2026, 12, 24⟩ .gericht = some true ∧
    meldepflicht140c ⟨2026, 12, 24⟩ .rechtsanwalt = some false ∧
    uebermittlung140c ⟨2026, 12, 24⟩ (.gerichtskommissaer true) = some .ja ∧ uebermittlung140c ⟨2026, 12, 24⟩ .erbe = some .nein := by
  decide

open NO.Substitutenbestellung NO.SubstitutWirkung in
/-- **Frage:** Mein Notar ist krank oder gestorben. Wer macht weiter?
    **Antwort:** Für die Vertretung wird ein Substitut bestellt (§ 119 Notariatsordnung). Bei Urlaub oder Krankheit, wenn es notwendig ist, ein Notarsubstitut; ist die Stelle durch Tod oder Verzicht verwaist, ein Notariatssubstitut. Manche Notare haben schon vorab einen Dauersubstituten (§ 120).
    Ihre Vollmacht für den Notar gilt auch für den Substituten. Aufträge an den Notar erlöschen aber, wenn die Stelle verwaist ist, etwa bei Tod (§ 123 Abs 1). Stand: 24. Dezember 2026.
    **Was Sie tun können:** Fragen Sie in der Kanzlei oder bei der Notariatskammer, wer der Substitut ist. Nach einem Todesfall erteilen Sie den Auftrag am besten neu und fragen nach Ihren Unterlagen. -/
theorem frage_notar_ausfall :
    substitutsart119 ⟨2026, 12, 24⟩ .krankheit .ja = some (.ja, .notarsubstitut) ∧ substitutsart119 ⟨2026, 12, 24⟩ .tod .nein = some (.ja, .notariatssubstitut) ∧
    vollmachtGilt123 ⟨2026, 12, 24⟩ .derNotar = some .ja ∧ auftrag123 ⟨2026, 12, 24⟩ true = some .erloschen ∧ auftrag123 ⟨2026, 12, 24⟩ false = some .bleibt := by
  decide

open NO.Kammeraufgaben AussStrG.Rekurs Grundlagen Grundlagen.Fristende in
/-- **Frage:** Ich halte die Rechnung des Notars für zu hoch. An wen wende ich mich?
    **Antwort:** War der Notar als Gerichtskommissär tätig (Verlassenschaft), setzt das Gericht die Gebühr mit Beschluss fest (§ 10 Abs 2 GKTG). Dagegen gibt es den Rekurs, in der Regel binnen 14 Tagen ab Zustellung (§ 46 Abs 1 AußStrG), und die Kammer wahrt diese Frist nicht. Sonst vermittelt die Notariatskammer, wenn Sie und der Notar über die verlangten Gebühren streiten (§ 134 Abs 2 Z 4 Notariatsordnung). Ein vor ihr beurkundeter Vergleich kann vollstreckt werden. Angenommen ist: Der Notar gehört zum Sprengel der Kammer. Stand: 24. Dezember 2026.
    **Was Sie tun können:** Ist ein Gerichtsbeschluss gekommen, achten Sie sofort auf die Frist. Sonst lassen Sie sich die Rechnung aufschlüsseln und schicken Ihre Einwände schriftlich an die Notariatskammer Ihres Bundeslandes. -/
theorem frage_notar_rechnung :
    vermittelt134 ⟨2026, 12, 24⟩ .notarUndPartei = some .notariatskammer ∧
    exekutionstitel134 ⟨2026, 12, 24⟩ .vergleichGebuehrenBeurkundetVonKammer = some .ja ∧
    rekursfristEnde46 kalender2026 (⟨2026, 3, 2⟩ : Datum).toTag = (⟨2026, 3, 16⟩ : Datum).toTag := by
  decide

end AustrianLawLean.Fragen.Rechtsberufe
