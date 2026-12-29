import AustrianLawLean.BgldJagdG.Betreten
import AustrianLawLean.BgldJagdG.Fuetterung
import AustrianLawLean.BgldJagdG.Wildfolge
import AustrianLawLean.BgldJagdG.Jagdpruefung

/-!
# Fragen: Unterwegs im Jagdgebiet, Wild füttern, Nachsuche und Jagdprüfung im Burgenland

Beispielfragen an die Module `Betreten`, `Fuetterung`, `Wildfolge` und `Jagdpruefung` des Burgenländischen Jagdgesetzes 2017. Die
Antworten gelten für das Burgenland und mit den im Dateikopf der Module genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdBurgenlandWild

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Unterwegs im Jagdgebiet -/

open BgldJagdG.Betreten in
/-- **Frage:** Sie wollen im Burgenland abseits der Wege durch ein Jagdgebiet spazieren, ohne Waffe oder Falle. Verbietet Ihnen das
    Jagdrecht das an einem gewöhnlichen Tag?
    **Antwort:** Nein, das Gehen allein ist nicht verboten. Verboten ist es abseits öffentlicher oder allgemein als Verbindung benützter
    Wege mit Gewehr, Fallen oder Fanggeräten. Das Wild dürfen Sie dabei aber nicht verfolgen oder beunruhigen. Anders ist es in einem gesperrten
    Wildschutzgebiet und während einer Treib-, Riegel- oder Drückjagd. Ob Sie den Grund betreten dürfen, richtet sich außerdem nach
    anderen Regeln, etwa dem Forstrecht und dem Eigentum. (§§ 100 Abs 1 und 101 Abs 1 Bgld. Jagdgesetz 2017) -/
theorem frage_spazieren_abseits : durchstreifenVerboten ⟨false, false, false, false⟩ = false := by decide

open BgldJagdG.Betreten in
/-- **Frage:** Im Burgenland läuft gerade eine Treibjagd. Dürfen Sie als Spaziergängerin oder Spaziergänger abseits von Straßen und
    Wegen durch das bejagte Gebiet gehen?
    **Antwort:** Nein. Während der Jagd dürfen Sie das Gebiet abseits öffentlicher oder allgemein als Verbindung benützter Wege nicht
    betreten und die Jagd nicht stören. Auf Aufforderung des Jagdschutzes müssen Sie sofort gehen. Sonst droht eine Geldstrafe bis 1 100 Euro. Land- und forstwirtschaftliche Arbeit bleibt
    erlaubt; die jagdausübungsberechtigte Person müssen Sie davon rechtzeitig verständigen. (§§ 100 Abs 3 und 162 Abs 3 Bgld. Jagdgesetz 2017) -/
theorem frage_treibjagd : beiJagdVerboten ⟨.treibjagd, true, false, false, false⟩ = ja ∧ strafeBisEuro = 1100 := by decide

open BgldJagdG.Betreten in
/-- **Frage:** In einem burgenländischen Wildschutzgebiet führt ein üblicher Wanderweg durch die gesperrte Fläche. Dürfen Sie ihn
    weiter gehen?
    **Antwort:** Ja, das Jagdrecht sperrt den üblichen Wanderweg nicht. Verboten ist das Betreten und Befahren abseits davon. Andere
    Sperren, etwa nach Forstrecht, bleiben möglich. (§ 96 Abs 2 Bgld. Jagdgesetz 2017) -/
theorem frage_wanderweg_im_schutzgebiet : schutzgebietVerboten ⟨true, true, false⟩ = false := by decide

open BgldJagdG.Betreten in
/-- **Frage:** Darf Ihr Hund im Burgenland beim Spaziergang frei durch ein Jagdgebiet streunen, wenn Sie dort nicht zur Jagd
    zugelassen sind?
    **Antwort:** Nein. Hunde und Katzen dürfen Sie im Jagdgebiet nicht herumstreifen lassen. Ein Hund, der wildert, darf außerdem unter
    Umständen vom Jagdschutz getötet werden. (§§ 101 Abs 1 und 70 Abs 3 Bgld. Jagdgesetz 2017) -/
theorem frage_hund_streunt : fremdVerboten true .herumstreifenLassen = ja := by decide

open BgldJagdG.Betreten in
/-- **Frage:** Sie finden im Burgenland ein Rehkitz allein in der Wiese. Dürfen Sie es aufheben und mitnehmen?
    **Antwort:** Nein. Jungwild dürfen Sie weder berühren noch aufnehmen. Kommt Wild doch in Ihren Besitz, müssen Sie das sofort der
    jagdberechtigten Person, dem Jagdschutzorgan oder der nächsten Polizeiinspektion melden. (§ 101 Abs 1 und 2 Bgld. Jagdgesetz
    2017) -/
theorem frage_rehkitz : fremdVerboten true .jungwildBeruehren = ja := by decide

open BgldJagdG.Betreten in
/-- **Frage:** Ein Fuchs sitzt in Ihrem Hausgarten im Burgenland. Verbietet Ihnen das Jagdrecht, ihn dort zu fangen und zu töten?
    **Antwort:** Nein, soweit es dem Schutz Ihres Eigentums dient. Als Besitzerin oder Besitzer von Haus und Garten dürfen Sie zu
    diesem Zweck Füchse, Steinmarder, Iltisse und Wiesel dort fangen und töten. Für die Art und Weise gelten andere Gesetze, vor allem der Tierschutz. (§ 101 Abs 5 Bgld. Jagdgesetz 2017) -/
theorem frage_fuchs_im_garten : imHofErlaubt true true .fuchsSteinmarderIltisWiesel ja nein = ja := by decide

open BgldJagdG.Betreten in
/-- **Frage:** Hasen sind trotz hasendichtem Zaun in Ihre Baumschule im Burgenland eingedrungen. Sie haben die jagdberechtigte Person
    vor einem Tag aufgefordert, sie zu erlegen. Dürfen Sie das jetzt selbst tun?
    **Antwort:** Nein, noch nicht. Erst wenn die Aufforderung nicht innerhalb von 48 Stunden erfüllt wurde, dürfen Sie die Hasen selbst
    erlegen. Sie müssen sie dann sofort abliefern. (§ 101 Abs 4 Bgld. Jagdgesetz 2017) -/
theorem frage_hasen_baumschule :
    selbstErlegen ⟨true, true, true, some 1440, false⟩ = false ∧ selbstErlegen ⟨true, true, true, some 2881, false⟩ = true := by decide

/-! ## Füttern und Vertreiben -/

open BgldJagdG.Betreten in
/-- **Frage:** Darf man im Burgenland als Nichtjägerin oder Nichtjäger im Winter Rehe füttern?
    **Antwort:** Nein. Wer nicht zur Jagd zugelassen ist, darf Wild weder füttern noch anlocken, zu keiner Jahreszeit.
    (§ 101 Abs 6 Bgld. Jagdgesetz 2017) -/
theorem frage_rehe_fuettern : fremdVerboten true .fuettern = ja := by decide

open BgldJagdG.Fuetterung in
/-- **Frage:** Rehe fressen Ihnen im Burgenland das Gemüse weg. Dürfen Sie sie mit Ihrem Hund vertreiben?
    **Antwort:** Nein. Sie dürfen Wild von Ihrem Grund fernhalten und vertreiben, aber nicht mit Hunden. Zäune sind erlaubt,
    Stacheldraht nicht. (§ 104 Abs 1 und 4 Bgld. Jagdgesetz 2017) -/
theorem frage_hund_vertreiben :
    abhaltenErlaubt .hunde false = nein ∧ abhaltenErlaubt (.zaunGitterMauer true) false = nein ∧
    abhaltenErlaubt (.zaunGitterMauer false) false = ja := by decide

open BgldJagdG.Fuetterung in
/-- **Frage:** Sie üben im Burgenland die Jagd aus und wollen im Juli wie im Winter eine Heufütterung für Rehe beschicken. Ist das
    erlaubt?
    **Antwort:** Nein. Von April bis September gilt ein Fütterungsverbot für Schalenwild. Anders ist es bei einer von der Behörde
    festgestellten Notzeit und in umfriedeten Eigenjagdgebieten und Wildgehegen. Ausnahmen kann auch eine Verordnung gegen
    Wildkrankheiten anordnen. Daneben gibt es eine kleine Ablenkungsfütterung im
    Wald gegen Wildschäden, mit eigenen strengen Bedingungen. (§ 88 Abs 1, 4, 8 und 9 Bgld. Jagdgesetz 2017) -/
theorem frage_heu_im_juli : schalenwildFuettern false false ⟨2027, 7, 15⟩ .wiederkaeuer .heu true = some .verboten := by decide

/-! ## Nachsuche -/

open BgldJagdG.Wildfolge in
/-- **Frage:** Sie haben im Burgenland ein Reh angeschossen, und es ist in das Nachbarrevier gewechselt. Es gibt keinen
    Wildfolgevertrag. Dürfen Sie dort weiterjagen?
    **Antwort:** Nein. Verfolgen und erlegen darf es dort nur, wer im Nachbarrevier jagdberechtigt ist. Markieren Sie Anschuss,
    Fluchtrichtung und möglichst den Übertritt. Die jagdausübungsberechtigte Person muss dafür sorgen, dass der Nachbar rasch
    verständigt wird und jemand bei der Nachsuche hilft. (§ 91 Abs 1 und 2 Bgld. Jagdgesetz
    2017) -/
theorem frage_wildfolge : weiterbejagen .keiner = nein ∧ pflicht .keiner false true = .kennzeichnen := by decide

/-! ## Jagdprüfung -/

open BgldJagdG.Jagdpruefung BgldJagdG.Jagdkarte in
/-- **Frage:** Sie sind 16 und wollen im Burgenland die Jagdprüfung machen. Werden Sie ohne Zustimmung Ihrer Eltern zugelassen?
    **Antwort:** Nein. Zwischen 16 und 18 brauchen Sie die Zustimmung der gesetzlichen Vertretung. Dazu kommen ein Erste-Hilfe-Kurs,
    die Prüfungsgebühr, und es darf kein Grund gegen eine Jagdkarte vorliegen. (§ 63 Abs 1 Bgld. Jagdgesetz 2017) -/
theorem frage_pruefung_mit_sechzehn :
    zulassung (beispiel 16) musterNachweise = nein ∧
    zulassung { beispiel 16 with zustimmungVertretung := true } musterNachweise = ja := by decide

open BgldJagdG.Jagdpruefung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Sie sind im Burgenland am 15. März 2027 bei der Jagdprüfung durchgefallen. Können Sie am 1. Mai noch einmal antreten?
    **Antwort:** Nein. Wiederholen dürfen Sie frühestens nach drei Monaten und insgesamt höchstens dreimal. (§ 63 Abs 8
    Bgld. Jagdgesetz 2017) -/
theorem frage_jagdpruefung_wiederholen_bgld :
    wiederholung argKalender musterVorpruefung ⟨2027, 5, 1⟩ = some nein := by decide +kernel

end AustrianLawLean.Fragen.JagdBurgenlandWild
