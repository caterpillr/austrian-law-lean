import AustrianLawLean.RAO.Haftpflicht
import AustrianLawLean.RAO.Honorar
import AustrianLawLean.RAO.Fassung2028
import AustrianLawLean.NO.Disziplinar
import AustrianLawLean.WTBG.Disziplinar

/-!
# Fragen: Rechtsanwälte, Notare und Wirtschaftstreuhänder

Beispielfragen an die Module von AP 157 (Rechtsanwaltsordnung, Notariatsordnung, Wirtschaftstreuhandberufsgesetz 2017). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Stand ist der 9. Dezember 2026.
Eine Frage betrifft die zum 1. Jänner 2028 kundgemachte Fassung der RAO und stellt beide Fassungen gegenüber. Keine Rechtsauskunft. Siehe README.
-/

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

end AustrianLawLean.Fragen.Rechtsberufe
