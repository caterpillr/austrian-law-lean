import AustrianLawLean.AVG.Bescheid
import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.VStG.Strafverfahren

/-!
# Fragen: Verwaltungsverfahren

Beispielfragen an die Module von AP 16. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsverfahren

/-! ## Fristen und Rechtsmittel im Verwaltungsverfahren -/

open AVG.Fristen ZustG.Zustellung VwGVG.Beschwerde in
set_option maxRecDepth 20000 in
/-- **Frage:** Mein Bescheid wurde am Freitag, dem 4. Dezember 2026, beim Postamt hinterlegt (die
    Verständigung lag ordnungsgemäß im Briefkasten). Ist meine Beschwerde noch rechtzeitig, wenn ich sie
    am Montag, dem 4. Jänner 2027, zur Post gebe, und am 5. Jänner?
    **Antwort:** Ja, am 4. Jänner noch: Der Bescheid gilt mit dem ersten Tag der Abholfrist als
    zugestellt (4. Dezember), die vier Wochen enden rechnerisch am Freitag 1. Jänner 2027 (Feiertag),
    dann Samstag und Sonntag, also am Montag 4. Jänner; am 5. Jänner wäre es verspätet. -/
theorem frage_beschwerdefrist_hinterlegung :
    zustellungHinterlegung kalender2026 { beginn := tagNr 2026 12 4, rueckkehr := .keine } = .zugestellt (tagNr 2026 12 4) ∧
    zulaessigkeit kalender2026 .bescheid false (some (tagNr 2026 12 4)) (tagNr 2027 1 4) = .zulaessig ∧
    zulaessigkeit kalender2026 .bescheid false (some (tagNr 2026 12 4)) (tagNr 2027 1 5) = .verspaetet := by
  decide

open VStG.Strafverfahren in
/-- **Frage:** Kann ich gegen eine Anonymverfügung Einspruch erheben, und was passiert, wenn ich nicht
    zahle?
    **Antwort:** Nein, gegen die Anonymverfügung ist kein Rechtsmittel zulässig (§ 49a Abs 6 VStG).
    Zahlt man nicht binnen vier Wochen nach der Ausfertigung, wird sie gegenstandslos, und die Behörde
    forscht nach dem Täter. -/
theorem frage_anonymverfuegung :
    rechtsbehelf .anonymverfuegung = .keiner ∧
    anonymStatus AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 4) none = .gegenstandslos := by
  decide

open VStG.Verjaehrung AVG.Fristen in
/-- **Frage:** Die Tat war am 4. Dezember 2026. Die erste Verfolgungshandlung der Behörde gegen mich
    (etwa eine Strafverfügung oder Aufforderung zur Rechtfertigung) wurde erst am 20. Dezember 2027
    gesetzt. Kann ich noch bestraft werden?
    **Antwort:** Nein, die Verfolgung ist verjährt: Binnen eines Jahres nach der Tat (bis Montag, 6. Dezember 2027:
    der 4. Dezember 2027 ist ein Samstag, das Fristende verschiebt sich nach § 33 Abs 2 AVG, so der VwGH)
    wurde keine Verfolgungshandlung gesetzt (§ 31 Abs 1 VStG). Eine Verfolgungshandlung wirkt auch, wenn der Beschuldigte davon keine Kenntnis
    erlangt hat (§ 32 Abs 2 VStG): hat die Behörde schon früher etwas gegen eine bestimmte Person
    unternommen, kommt es auf den Zeitpunkt des Meldens nicht an; das Modell nimmt die Tage der
    Verfolgungshandlungen als Eingabe. Auch nach einer rechtzeitigen Verfolgungshandlung erlischt die Strafbarkeit mit
    dem Ablauf von drei Jahren. -/
theorem frage_verjaehrung :
    pruefe (some kalender2026) tat20261204 0 [tagNr 2027 12 20] (tagNr 2028 1 15) = .verfolgungsverjaehrt ∧
    pruefe (some kalender2026) tat20261204 0 [tagNr 2027 12 6] (tagNr 2028 1 15) ≠ .verfolgungsverjaehrt ∧
    pruefe (some kalender2026) tat20261204 0 [tagNr 2026 12 14] (tagNr 2029 12 10) = .strafbarkeitsverjaehrt := by
  decide

open VwGVG.Beschwerde AVG.Fristen in
/-- **Frage:** Die Behörde hat über meinen Antrag, der am 4. Dezember 2026 bei ihr einlangte, noch nicht
    entschieden. Kann ich am 7. Juni 2027 eine Säumnisbeschwerde erheben, und am 3. Juni 2027?
    **Antwort:** Ja, am 7. Juni 2027, denn die sechs Monate sind am 4. Juni 2027 abgelaufen; am 3. Juni
    nein. Die Beschwerde wird aber abgewiesen, wenn die Verzögerung nicht überwiegend auf Verschulden der
    Behörde beruht (§ 8 Abs 1 VwGVG). -/
theorem frage_saeumnisbeschwerde :
    saeumnisErhebbar kalender2026 ⟨2026, 12, 4⟩ 6 0 false (tagNr 2027 6 7) = true ∧
    saeumnisErhebbar kalender2026 ⟨2026, 12, 4⟩ 6 0 false (tagNr 2027 6 3) = false ∧
    saeumnisAusgang true false = .abzuweisen := by
  decide

open AVG.Fristen AVG.Bescheid in
/-- **Frage:** Ich lag unvorhergesehen im Krankenhaus und habe die Frist versäumt; entlassen wurde ich am
    11. Jänner 2027. Bekomme ich Wiedereinsetzung, wenn ich am 25. Jänner 2027 den Antrag samt der
    nachgeholten Handlung stelle, und wenn ich erst am 26. Jänner komme?
    **Antwort:** Ja, am 25. Jänner (zwei Wochen nach Wegfall des Hindernisses, unter der Annahme, dass das
    Ereignis glaubhaft ist, höchstens ein minderer Grad des Versehens vorliegt und ich durch die Versäumung einen Rechtsnachteil
    erleide, den das Modell als Wertung mit `ja` ansetzt); nein, am 26. Jänner ist der Antrag verspätet (§ 71 Abs 2 AVG), gleich wie
    die Wertung zum Rechtsnachteil ausfällt. -/
theorem frage_wiedereinsetzung :
    entscheide kalender2026 { grund := .ereignis true true .keines, wegfall := tagNr 2027 1 11,
                              antragTag := tagNr 2027 1 25, rechtsnachteil := .ja } = .zuBewilligen ∧
    entscheide kalender2026 { grund := .ereignis true true .keines, wegfall := tagNr 2027 1 11,
                              antragTag := tagNr 2027 1 26 } = .verspaetet := by
  decide

open VStG.Strafverfahren in
/-- **Frage:** Ich habe gegen eine Strafverfügung über 150 Euro Einspruch erhoben. Kann das Straferkenntnis
    jetzt 300 Euro betragen?
    **Antwort:** Nein, im Straferkenntnis nach dem Einspruch darf keine höhere Strafe verhängt werden als in
    der Strafverfügung (§ 49 Abs 2 VStG); es bleibt höchstens bei 150 Euro. -/
theorem frage_strafe_nach_einspruch :
    strafeNachEinspruch 150 300 = 150 := by
  decide

open VStG.Strafverfahren AVG.Fristen in
/-- **Frage:** Ich habe die Anonymverfügung einen Tag zu spät bezahlt. Was passiert jetzt?
    **Antwort:** Die Anonymverfügung ist gegenstandslos. Ist Ihr Geld aber eingegangen, bevor die Behörde Nachforschungen nach dem
    Täter eingeleitet hat, darf sie nicht mehr verfolgen. Sonst bekommen Sie den Betrag zurück oder er wird angerechnet, wenn Sie
    die Zahlung im Verfahren nachweisen. -/
theorem frage_anonymverfuegung_zu_spaet :
    anonymStatus kalender2026 (tagNr 2026 11 2) (some (tagNr 2026 12 1)) = .gegenstandslos ∧
    verfolgungUnterlassen .gegenstandslos true = .ja ∧ verfolgungUnterlassen .gegenstandslos false = .nein ∧
    erstattungOderAnrechnung false true = true := by
  decide

open VStG.Strafverfahren AVG.Fristen in
/-- **Frage:** Was passiert, wenn ich beim Organmandat nicht zahle oder die Zahlung verweigere?
    **Antwort:** Dann ist das Mandat gegenstandslos und es wird Anzeige an die Behörde erstattet. Mit dem Zahlschein haben Sie zwei
    Wochen Zeit, und das Geld muss in dieser Zeit mit der richtigen Kennnummer auf dem Konto ankommen. Ein Rechtsmittel gegen das
    Mandat selbst gibt es nicht. -/
theorem frage_organmandat_nicht_bezahlt :
    organStatus kalender2026 (tagNr 2026 11 26) true none = .gegenstandslos ∧
    organStatus kalender2026 (tagNr 2026 11 26) false none = .gegenstandslos ∧
    organStatus kalender2026 (tagNr 2026 11 26) false (some (tagNr 2026 12 10)) = .bezahlt ∧
    organStatus kalender2026 (tagNr 2026 11 26) false (some (tagNr 2026 12 11)) = .gegenstandslos ∧
    rechtsbehelf .organstrafverfuegung = .keiner := by
  decide

end AustrianLawLean.Fragen.Verwaltungsverfahren
