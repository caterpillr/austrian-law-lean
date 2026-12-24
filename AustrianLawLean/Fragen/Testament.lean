import AustrianLawLean.ABGB.TestamentForm
import AustrianLawLean.ABGB.TestamentWiderruf
import AustrianLawLean.ABGB.TestamentZerstoerung
import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.AussStrG.Verlassenschaftsverfahren
import AustrianLawLean.AussStrG.Erbantrittsverfahren
import AustrianLawLean.AussStrG.Erbrechtsfeststellung
import AustrianLawLean.AussStrG.Nachlasssicherung
import AustrianLawLean.AussStrG.NachEinantwortung

/-!
# Fragen: Testament und Verlassenschaftsverfahren

Beispielfragen an die Module zum Testament und zum Verlassenschaftsverfahren (ABGB, AußStrG). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Testament

/-! ## Ein Testament richtig errichten -/

open ABGB.TestamentForm in
/-- **Frage:** Ich habe mein Testament am Computer geschrieben, ausgedruckt und mit meinem Namen
    unterschrieben. Zeugen waren keine dabei. Ist das gültig?
    **Antwort:** Nein, wer schriftlich ohne Zeugen verfügt, muss die Verfügung eigenhändig schreiben
    und eigenhändig unterschreiben (§ 578 ABGB). Ein Ausdruck genügt nicht. Mit drei gleichzeitig
    anwesenden fähigen Zeugen kann man aber ein fremdhändiges Testament errichten (§ 579 ABGB). -/
theorem frage_ausdruck_ohne_zeugen :
    pruefeEigenhaendig { textEigenhaendig := false, unterschriftEigenhaendig := true }
      = .mangel .textNichtEigenhaendig ∧
    pruefeFremdhaendig { zeugen := dreiZeugen } = .formgueltig := by
  decide

open ABGB.TestamentForm in
/-- **Frage:** Bei meinem fremdhändigen Testament soll als dritter Zeuge der Mann meiner Tochter
    unterschreiben, die ich zur Erbin einsetze. Geht das?
    **Antwort:** Nein, der Ehegatte des Erben ist als Zeuge für die zugedachte Zuwendung nicht fähig
    (§ 588 Abs 1 ABGB). Das Testament wäre formungültig, auch wenn sonst alles stimmt. -/
theorem frage_schwiegersohn_als_zeuge :
    pruefeFremdhaendig
      { zeugen := [{ alter := 50 }, { alter := 61 }, { alter := 40, bedachtOderNahestehend := true }] }
      = .mangel .zeugeUnfaehig := by
  decide

open ABGB.TestamentForm in
/-- **Frage:** Mein Nachbar hat mir mein Testament nach meinem Diktat aufgeschrieben. Er erbt nichts.
    Darf er auch einer der drei Zeugen sein?
    **Antwort:** Ja, der Verfasser einer nicht vom Verfügenden geschriebenen Erklärung kann zugleich
    Zeuge sein (§ 590 ABGB); nur wenn er selbst bedacht wird, nicht (§ 591 ABGB). Wer nicht lesen
    kann, darf sich von ihm aber nicht vorlesen lassen. -/
theorem frage_verfasser_als_zeuge :
    pruefeFremdhaendig
      { zeugen := [{ alter := 50, verfasser := true }, { alter := 61 }, { alter := 44 }] }
      = .formgueltig ∧
    pruefeFremdhaendig
      { zeugen := [{ alter := 50, verfasser := true }, { alter := 61 }, { alter := 44 }],
        kannLesen := false, vorgelesenUndBekraeftigt := true, zeugenKennenInhalt := true,
        vorleserIstVerfasser := true } = .mangel .vorlesenFehlt := by
  decide

/-! ## Das Nottestament -/

open ABGB.TestamentForm in
/-- **Frage:** Ich habe im Spital nach einem Herzinfarkt vor zwei Zeugen ein Nottestament gemacht und
    wurde vor zwei Monaten entlassen. Gilt es noch? Und nach fünf Monaten?
    **Antwort:** Ja, nach zwei Monaten noch: Das Nottestament verliert erst drei Monate nach Wegfall
    der Gefahr seine Gültigkeit (§ 584 Abs 2 ABGB). Nach fünf Monaten gilt es als nicht errichtet. -/
theorem frage_nottestament_zwei_monate :
    nottestamentBesteht (some 2) = true ∧ nottestamentBesteht (some 5) = false := by
  decide

/-! ## Erben und Haften -/

open ABGB.Erbantritt in
/-- **Frage:** Mein Vater hat Schulden von 80 000 Euro und Vermögen von 50 000 Euro. Muss ich bei einer
    bedingten Erbantrittserklärung etwas aus eigener Tasche zahlen? Und bei einer unbedingten?
    **Antwort:** Nein, bedingt haftet der Erbe nur so weit, wie die Verlassenschaft reicht (§ 802
    ABGB). Ja, unbedingt haftet er persönlich auch darüber hinaus (§ 801 ABGB), hier mit 30 000 Euro. -/
theorem frage_bedingt_oder_unbedingt :
    eigenesVermoegen .bedingt 5000000 8000000 = 0 ∧
    eigenesVermoegen .unbedingt 5000000 8000000 = 3000000 := by
  decide

open AussStrG.Verlassenschaftsverfahren in
/-- **Frage:** Mein Vater hinterlässt nur ein Konto mit 4 000 Euro. Muss ein Verlassenschaftsverfahren
    durchgeführt werden?
    **Antwort:** Nein, in der Regel nicht. Solange das Guthaben und das übrige Vermögen zusammen nicht über 5 000 Euro liegen (Schulden werden nicht abgezogen) und nichts in ein öffentliches Buch einzutragen ist, unterbleibt die Abhandlung,
    wenn niemand, der dazu berechtigt ist, die Fortsetzung beantragt (§ 153 Abs 1 AußStrG). Gehört ein Grundstück dazu, wird nach der hier vertretenen Auslegung abgehandelt. Damit die Bank auszahlt, beantragen Sie beim Gericht die Ermächtigung, das Vermögen zu übernehmen (§ 153 Abs 2);
    in OGH 2 Ob 83/19y wurde der Antrag bei der Todesfallaufnahme gestellt. Angenommen sind ein Todesfall ab dem 17. August 2015 und österreichisches Erbrecht. -/
theorem frage_kleiner_nachlass :
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 400000, eintragungNoetig := false, einantwortung := none } = some .abhandlungUnterbleibt ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 400000, eintragungNoetig := false, fortsetzungsantrag := true, einantwortung := none } = some .verfahrenLaeuft ∧
    ausgang { todestag := ⟨2026, 1, 1⟩, aktiven := 400000, eintragungNoetig := true, einantwortung := none } = some .verfahrenLaeuft ∧
    AussStrG.AbhandlungUnterbleiben.ermaechtigung153 ⟨2026, 1, 1⟩ .ja true true .ja = some .besteht := by
  decide

open AussStrG.Erbantrittsverfahren AussStrG.Erbrechtsfeststellung in
/-- **Frage:** Der Notar hat mich aufgefordert zu sagen, ob ich das Erbe antrete, und ich habe die Frist versäumt. Ist das Erbe jetzt weg?
    **Antwort:** Nein, durch die versäumte Frist allein nicht. Sie werden zunächst am Verfahren nicht mehr beteiligt, solange Sie die Erklärung nicht nachholen (§ 157 Abs 3 AußStrG). Nachholen
    können Sie sie, bis das Gericht an seinen Einantwortungsbeschluss gebunden ist, also in der Regel bis dieser Beschluss das Gericht verlassen hat (§§ 40, 164). Danach bleibt nur die Klage.
    Warten Sie daher nicht: Geben Sie die Erklärung möglichst bald bei dem Notar ab, der Sie aufgefordert hat. Angenommen ist ein laufendes Verfahren mit ordentlicher Aufforderung. -/
theorem frage_erbantritt_frist_versaeumt :
    saeumnis157 .ja true false false = ⟨.ja, .nichtGeregelt⟩ ∧ spaeteErklaerung 100 none none = .laufend ∧
    spaeteErklaerung 100 (some 50) none = .neuerlich161bis163 ∧ spaeteErklaerung 100 (some 50) (some 60) = .nurKlage := by
  decide

open AussStrG.Nachlasssicherung in
/-- **Frage:** Beim Ausräumen der Wohnung habe ich ein Testament meiner verstorbenen Tante gefunden. Ich glaube, es ist ungültig. Muss ich es trotzdem abgeben?
    **Antwort:** Ja. Wer vom Tod erfährt und so eine Urkunde bei sich hat, muss sie ohne Verzögerung dem Gerichtskommissär schicken, auch wenn er sie für ungültig oder überholt hält
    (§ 151 AußStrG). Gerichtskommissär ist ein Notar; welcher zuständig ist, erfahren Sie beim Bezirksgericht. Ob das Testament gilt, wird erst im Verfahren geprüft. -/
theorem frage_testament_gefunden :
    uebermittlungspflicht .letztwilligeAnordnung true true = .besteht := by
  decide

open AussStrG.Nachlasssicherung in
/-- **Frage:** Mein Vater ist gestorben, sein Konto ist gesperrt und ich kann das Begräbnis nicht bezahlen. Kann ich an das Geld?
    **Antwort:** Möglich. Der Notar, der für die Verlassenschaft zuständig ist, kann die Kosten eines einfachen Begräbnisses ausfolgen oder freigeben, auch bei einem gesperrten Konto (§§ 148, 149
    AußStrG). Ein Recht darauf gibt es nicht: Nach der Rechtsprechung ist das der letzte Weg, wenn niemand die Kosten selbst trägt oder vorstreckt. Angenommen sind Begräbniskosten von 8 000 Euro,
    davon für ein einfaches Begräbnis 5 000 Euro: Dann kommen höchstens 5 000 Euro in Betracht. Fragen Sie beim Notar und heben Sie die Rechnung auf. -/
theorem frage_begraebnis_konto_gesperrt :
    freigabeHoechstens 500000 800000 = 500000 ∧ freigabeInBetracht .nein = .ja ∧ freigabeInBetracht .ja = .nein ∧ sperreFreigeben true true = .besteht := by
  decide

open ABGB.TestamentZerstoerung in
/-- **Frage:** Ich habe mein Testament in zwei gleichlautenden Ausfertigungen errichtet und eine davon
    zerrissen. Habe ich es damit widerrufen?
    **Antwort:** Nein, im Zweifel nicht: Von mehreren gleichlautenden Urkunden genügt die Zerstörung einer im Zweifel nicht
    (§ 721 Satz 2 ABGB). Anders ist es nach OGH RS0120603, wenn Ihr Wille klar auf die Vernichtung des Testaments gerichtet
    war und die zweite Ausfertigung nur aus einem Irrtum erhalten blieb. Hätte es nur eine Urkunde gegeben, wäre das
    Zerreißen ein Widerruf. Angenommen: Todesfall ab 1. Jänner 2017, testierfähig, selbst zerrissen, mit dem Willen, es
    aufzuheben, ohne Irrtum, keine weiteren Umstände gegen den Zweifel. -/
theorem frage_eine_von_zwei_urkunden :
    let v : Vernichtung := ⟨.selbst, .nurEine, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩
    folge v = .imZweifelKeinWiderruf ∧
    folge { v with willeKlarAufVernichtung := .ja, zweitesNurAusIrrtumErhalten := .ja } = .widerrufen ∧
    folge { v with urkunden := .alle } = .widerrufen := by
  decide

open ABGB.TestamentWiderruf ABGB.TestamentZerstoerung in
/-- **Frage:** Ich habe ein Testament errichtet und später ein zweites, das ich wieder zerrissen habe.
    Gilt wieder das erste, das schriftlich und unversehrt im Schrank liegt?
    **Antwort:** Ja, im Zweifel lebt die frühere Verfügung wieder auf (§ 723 ABGB), wenn Sie das zweite wirksam widerrufen
    haben. Angenommen: Todesfall ab 1. Jänner 2017, testierfähig, die einzige Urkunde selbst zerrissen, mit dem Willen, sie
    aufzuheben, ohne Irrtum (OGH RS0012774, RS0153228). Fehlt dieser Wille, ist das zweite nicht widerrufen; bei einem
    beachtlichen Irrtum auch nicht (siehe die Fragen zum vernichteten Testament). Eine frühere bloß mündliche Verfügung lebt
    nicht wieder auf, außer sie war mündlich notariell (§ 723 Satz 2; bewiesen ist hier nur der Fall der bloß mündlichen
    Verfügung, nicht die Ausnahme). -/
theorem frage_zweites_testament_zerrissen :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩
    folge v = .widerrufen ∧
    widerrufW { v with aufhebungswille := .nein } = .nein ∧
    fruehereLebtAuf true false false = true ∧
    fruehereLebtAuf true true false = false := by
  decide

open AussStrG.NachEinantwortung in
/-- **Frage:** Das Verfahren nach dem Tod meiner Mutter ist längst abgeschlossen. Jetzt habe ich ein Sparbuch von ihr gefunden. Was nun?
    **Antwort:** Melden Sie es dem Notar, der als Gerichtskommissär zuständig war. Hat das Verfahren mit der Einantwortung geendet, ergänzt er das Inventar oder fordert die Erben auf, die
    Vermögenserklärung zu ergänzen; ein neuer Beschluss ist in der Regel nicht nötig (§ 183 Abs 2 AußStrG). War die Abhandlung unterblieben oder wurde das Vermögen
    Gläubigern an Zahlungs statt überlassen (bei kleinen, verschuldeten Nachlässen), wird über die neue Gesamtsumme neu entschieden (§ 183 Abs 3 AußStrG, OGH 2 Ob 4/25i).
    Wer die Fortsetzung beantragt, sollte Belege für das Sparbuch mitbringen. Angenommen ist ein Verfahren nach österreichischem Recht. -/
theorem frage_sparbuch_nachtraeglich :
    folgen183 .einantwortung false = some [.erbenZurErgaenzungDerVermoegenserklaerungAuffordern, .paragraph178Abs2Anwenden] ∧
    folgen183 .abhandlungUnterblieben false = some [.neuEntscheidenNachParagraph153ff] ∧
    folgen183 .ueberlassungAnZahlungsStatt false = some [.neuEntscheidenNachParagraph153ff] := by
  decide

open AussStrG.NachEinantwortung in
/-- **Frage:** Ich habe mir für das Verlassenschaftsverfahren eine Anwältin genommen. Bekomme ich die Kosten ersetzt?
    **Antwort:** In der Regel nicht: Im Verlassenschaftsverfahren werden Vertretungskosten nicht ersetzt (§ 185 AußStrG), außer im Verfahren über das Erbrecht, also wenn gestritten wird, wer erbt.
    Ob Sie dort etwas ersetzt bekommen, richtet sich nach den allgemeinen Regeln und dem Ausgang. -/
theorem frage_anwaltskosten_verlassenschaft :
    vertretungskostenErsatz185 false = .ausgeschlossen ∧ vertretungskostenErsatz185 true = .nichtGeregelt := by
  decide

open AussStrG.NachEinantwortung in
/-- **Frage:** Die Einantwortung ist rechtskräftig, und zum Erbe gehört eine Wohnung. Wer trägt mich ins Grundbuch ein?
    **Antwort:** Sie beantragen die Eintragung beim Grundbuchsgericht (§ 182 Abs 1 AußStrG). Stellen die Berechtigten innerhalb angemessener Zeit, die ein Jahr nicht wesentlich überschreiten soll, keinen
    Antrag, muss das der Gerichtskommissär an ihrer Stelle tun (§ 182 Abs 2). Angenommen ist, dass das Grundbuch erst auf Grund der Einantwortung zu ändern ist. -/
theorem frage_grundbuch_nach_einantwortung :
    entscheidet182 true true = some .grundbuchsgericht ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2027, 6, 1⟩ false .ja = .besteht := by
  decide

end AustrianLawLean.Fragen.Testament
