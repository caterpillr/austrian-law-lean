import AustrianLawLean.MarkSchG.Kollektivmarken
import AustrianLawLean.MarkSchG.Herkunftsschutz
import AustrianLawLean.MarkSchG.Herkunftsverfahren
import AustrianLawLean.MarkSchG.Vertreter
import AustrianLawLean.MarkSchG.Schutzdauer

/-!
# Fragen: Vereinsmarke, geschützte Herkunft und Vertretung vor dem Patentamt

Fragen von Vereinen, kleinen Betrieben und Privatpersonen: ob ein Verein eine gemeinsame Marke anmelden kann, was in ihrer Satzung stehen
muss, ob man einen geschützten Namen mit „nach Art von“ verwenden darf und ob man andere gegen Geld vor dem Patentamt vertreten darf
(Markenschutzgesetz 1970). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MarkeVerbandUndHerkunft

open AustrianLawLean.MarkSchG.Kollektivmarken AustrianLawLean.MarkSchG.Herkunftsschutz AustrianLawLean.MarkSchG.Herkunftsverfahren
  AustrianLawLean.MarkSchG.Vertreter AustrianLawLean.MarkSchG.Schutzdauer

/-! ## Verbandsmarke -/

/-- **Frage:** Kann unser Verein in Österreich eine gemeinsame Marke für seine Mitglieder anmelden? **Antwort:** Ja, als Verbandsmarke, wenn der
    Verein rechtsfähig ist, die Marke die Waren oder Dienstleistungen der Mitglieder kennzeichnen soll und sie von anderen unterscheiden
    kann. Er braucht dafür eine Satzung mit bestimmten Angaben. Ob sonst ein Grund gegen die Eintragung spricht, etwa fehlende
    Unterscheidungskraft, prüft das Patentamt zusätzlich. -/
theorem frage_vereinsmarke_anmelden :
    verbandsanmeldungMoeglich verein = .ja ∧ verbandsanmeldungMoeglich { verein with verbandMitRechtspersoenlichkeit := .nein } = .nein ∧
    verbandsanmeldungMoeglich { verein with fuerMitglieder := .nein } = .nein ∧
    verbandsanmeldungMoeglich { verein with unterscheidungsgeeignet := .nein } = .nein := by decide

/-- **Frage:** Reicht in Österreich für die Verbandsmarke eine Satzung mit Name, Sitz, Zweck und dem Kreis der zur Benutzung Berechtigten?
    **Antwort:** Nein. Es fehlen die Vertretung des Verbands, die Bedingungen der Benutzung samt Sanktionen und die Rechte und Pflichten bei
    einer Verletzung. Besteht die Marke nur aus einer Angabe zur geografischen Herkunft, muss außerdem jeder aus dem Gebiet, der die
    Bedingungen erfüllt, Mitglied werden können. -/
theorem frage_vereinsmarke_satzung :
    ({ satzung with zweckUndVertretung := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with bedingungenMitSanktionen := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with rechteUndPflichtenBeiVerletzung := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with herkunftsmarke := true } : Verbandssatzung).vollstaendig = .nein ∧ satzung.vollstaendig = .ja := by decide

/-- **Frage:** Darf ich in Österreich ein Gütezeichen als Gewährleistungsmarke anmelden, wenn ich selbst solche Waren liefere?
    **Antwort:** Nein. Eine Gewährleistungsmarke kann nur anmelden, wer selbst keine gewerbliche Tätigkeit ausübt, die die Lieferung der
    gewährleisteten Waren oder Dienstleistungen umfasst. Ein Hersteller kann stattdessen an eine Verbandsmarke oder eine eigene Marke
    denken; ob diese eingetragen wird, prüft das Patentamt. -/
theorem frage_guetezeichen_selbst_liefern :
    gewaehrleistungAnmeldungMoeglich { guetezeichen with anmelderLiefertSelbst := .ja } = .nein ∧
    gewaehrleistungAnmeldungMoeglich guetezeichen = .ja := by decide

/-- **Frage:** Darf in Österreich ein Mitglied, das die Verbandsmarke benutzen darf, selbst wegen ihrer Verletzung klagen? **Antwort:** Nein, nicht ohne
    Zustimmung des Verbands, außer die Satzung der Marke bestimmt etwas anderes. Den Schaden der Mitglieder kann auch der Verband in deren
    Namen verlangen. -/
theorem frage_vereinsmarke_klage :
    mitgliedsKlageSperre .nein .nein = .ausgeschlossen ∧ mitgliedsKlageSperre .nein .ja = .nichtAusDieser ∧
    mitgliedsKlageSperre .ja .nein = .nichtAusDieser ∧ verbandVerlangtEntschaedigung .ja .ja = .besteht := by decide

/-- **Frage:** Was kostet die Anmeldung einer Verbandsmarke beim österreichischen Patentamt? **Antwort:** 450 Euro bis drei Klassen, elektronisch 430 Euro, ab der
    vierten Klasse je 75 Euro mehr. Schriftengebühren kommen dazu. Die Erneuerung kostet 1 300 Euro. -/
theorem frage_vereinsmarke_gebuehr :
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke false 3 = 45000 ∧
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke true 1 = 43000 ∧
    anmeldegebuehrCent .verbandsOderGewaehrleistungsmarke false 4 = 52500 ∧
    erneuerungsgebuehrCent .verbandsOderGewaehrleistungsmarke = 130000 := by decide

/-! ## Geschützte Herkunft -/

/-- **Frage:** Darf ich meinen Käse in Österreich „nach Art von“ eines geschützten Herkunftsnamens nennen und verkaufen? **Antwort:** Nein, wenn
    das auf die geschützte Bezeichnung anspielt und keine Ausnahme des Unionsrechts greift, auch wenn Sie den wahren Ursprung angeben.
    Berechtigte, Fördervereine, Kammern und der Gewerkschaftsbund können Unterlassung verlangen; Berechtigte bekommen bei Verschulden
    Schadenersatz oder Ihren Gewinn. Eine Strafe gibt es nur bei Vorsatz und nur auf Verlangen eines Berechtigten: bis 360 Tagessätze,
    gewerbsmäßig bis zwei Jahre Freiheitsstrafe. Für Wein und Spirituosen ist das offen. Wer die Spezifikation erfüllt, darf den Namen
    führen (Ausnahme des Unionsrechts). -/
theorem frage_nach_art_von :
    herkunftUnterlassung .berechtigt .ja .ja .agrarOderLebensmittel = .besteht ∧
    herkunftUnterlassung .kammerOderGewerkschaftsbund .ja .ja .agrarOderLebensmittel = .besteht ∧
    herkunftUnterlassung (.foerderverein .ja) .ja .ja .agrarOderLebensmittel = .besteht ∧
    (herkunftGeld .ja .ja .ja .agrarOderLebensmittel .leicht .nein .nein).schadenersatzOderGewinn = .besteht ∧
    (herkunftGeld .ja .ja .ja .agrarOderLebensmittel .keines .nein .nein).schadenersatzOderGewinn = .nichtAusDieser ∧
    herkunftStrafbar kaese = .ja ∧ herkunftStrafbar { kaese with ausnahme := .ja } = .nein ∧
    herkunftStrafbar { kaese with vorsaetzlich := .nein } = .nein ∧
    herkunftHoechststrafe kaese = .geldstrafe 360 ∧ herkunftHoechststrafe { kaese with gewerbsmaessig := .ja } = .freiheitsstrafe 24 ∧
    herkunftVerfolgungAusgeschlossen false true false false = .ausgeschlossen ∧
    herkunftStrafbar { kaese with erzeugnis := .anderes } = .offen ∧
    herkunftUnterlassung .berechtigt .ja .ja .anderes = .offen := by decide

/-- **Frage:** Kann ich gegen den neuen Antrag, einen Namen aus meiner Gegend in Österreich schützen zu lassen, noch nach zwei Monaten Einspruch
    erheben? **Antwort:** Ja, wenn Sie ein berechtigtes Interesse haben und in Österreich niedergelassen oder ansässig sind: drei Monate
    lang ab der elektronischen Veröffentlichung des Antrags beim Patentamt. Der begründete Einspruch mit allen Beilagen muss bis zum
    letzten Tag dort eingelangt sein; eine Wiedereinsetzung gibt es nicht. Die Gebühr beträgt 156 Euro. Reichen Sie ihn
    vorsichtshalber auf Papier und elektronisch ein: Für Anträge ist beides vorgeschrieben, zu Einsprüchen sagt die Verordnung nichts. -/
theorem frage_herkunft_einspruch :
    nationalerEinspruch ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ .ja = .ja ∧ nationalerEinspruch ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ .ja = .ja ∧
    nationalerEinspruch ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ .ja = .nein ∧ einspruchsgebuehrCent = 15600 := by decide +kernel

/-- **Frage:** Kann ich in Österreich gegen die Entscheidung des Patentamts über einen Herkunftsnamen Rekurs erheben, etwa als Betrieb
    nebenan? **Antwort:** Ja, mit berechtigtem Interesse und Sitz oder Niederlassung in Österreich, binnen zwei Monaten ab der
    elektronischen Veröffentlichung der Entscheidung. Es genügt, den Rekurs rechtzeitig einzubringen; eine Wiedereinsetzung gibt es
    nicht. Für eine Abweisung des Antrags sieht das Gesetz keine elektronische Veröffentlichung vor; dort ist der Fristbeginn offen. -/
theorem frage_herkunft_rekurs :
    rekurs .ja .ja ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = .ja ∧ rekurs .ja .ja ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ = .nein ∧
    rekurs .nein .ja ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = .nein ∧ rekurs .ja .nein ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = .nein ∧
    rekurs .ja .ja ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .offen := by decide +kernel

/-! ## Vertretung vor dem Patentamt -/

/-- **Frage:** Darf ich in Österreich ohne Berufsbefugnis gegen Geld Markenanmeldungen für andere beim Patentamt verfassen? **Antwort:** Nein,
    wenn Sie das gewerbsmäßig tun: Das ist Winkelschreiberei und kostet bis zu 4 360 Euro Verwaltungsstrafe. Gewerbsmäßig heißt
    selbständig, regelmäßig und mit der Absicht, etwas zu verdienen (so der VwGH zur Winkelschreiberei nach dem EGVG, 31. Mai 2012,
    2010/06/0207). Wer einmal ohne Entgelt hilft, tut das nicht. Ebenso verboten sind Auskünfte, Vertretung im Inland und das Anbieten
    dieser Leistungen. Angestellte eines wirtschaftlich verbundenen Unternehmens dürfen dieses vertreten; ob sie für es auch Schriftstücke
    verfassen, Auskünfte geben oder das anbieten dürfen, ist offen. -/
theorem frage_marken_fuer_andere :
    winkelschreiberei .nein .ja .schriftstueckVerfassen .nein = .ja ∧ winkelschreiberei .nein .ja .auskuenfte .nein = .ja ∧
    winkelschreiberei .nein .ja .vertretenImInland .nein = .ja ∧ winkelschreiberei .nein .ja .anbieten .nein = .ja ∧
    winkelschreiberei .nein .nein .schriftstueckVerfassen .nein = .nein ∧
    winkelschreiberei .nein .ja .vertretenImInland .ja = .nein ∧ winkelschreiberei .nein .ja .schriftstueckVerfassen .ja = .offen ∧
    winkelschreibereiHoechstStrafeCent .ja = some 436000 := by decide

end AustrianLawLean.Fragen.MarkeVerbandUndHerkunft
