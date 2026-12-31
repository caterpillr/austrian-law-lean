import AustrianLawLean.InnsbruckStR.Gemeinderat
import AustrianLawLean.InnsbruckStR.Sitzung
import AustrianLawLean.StmkHeilpaed.Organisation

/-!
# Fragen: Stadtrecht Innsbruck (Tirol) und Organisationsstatut Heilpädagogische Kindergärten (Steiermark)

Beispielfragen an `InnsbruckStR/Gemeinderat.lean`, `InnsbruckStR/Sitzung.lean` (Innsbrucker Stadtrecht 1975) und
`StmkHeilpaed/Organisation.lean` (Steiermark). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StadtrechteRest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.InnsbruckStR
open AustrianLawLean.StmkHeilpaed

/-- **Frage:** Ist der Gemeinderat in Innsbruck (Tirol) beschlussfähig, wenn 20 seiner 40 Mitglieder anwesend sind?
    **Antwort:** Nein. Beschlussfähig ist er erst, wenn mehr als die Hälfte der Mitglieder anwesend ist, also ab 21 (§ 22 Abs 1 Innsbrucker Stadtrecht 1975). -/
theorem frage_innsbruck_beschlussfaehig_20 :
    Gemeinderat.beschlussfaehigW 20 = .nein ∧ Gemeinderat.beschlussfaehigW 21 = .ja := by
  decide +kernel

/-- **Frage:** Wird in Innsbruck (Tirol) ein Antrag angenommen, wenn bei 30 Anwesenden 10 dafür, 9 dagegen stimmen und 11 sich enthalten?
    **Antwort:** Ja. Enthaltende zählen bei der Abstimmung nicht als anwesend, also stehen 10 Ja gegen 9 Nein (§ 22 Abs 2). Bei 10 zu 10 ist es ein Gleichstand und abgelehnt. Das Modell rechnet hier, dass Anwesende ohne Stimme als Enthaltende gelten (Lesart). -/
theorem frage_innsbruck_enthaltung_angenommen :
    Gemeinderat.beschlussW false 30 10 9 = .angenommen ∧ Gemeinderat.beschlussW false 30 10 10 = .abgelehnt := by
  decide +kernel

/-- **Frage:** Ist die Einberufung in Innsbruck (Tirol) rechtzeitig, wenn 14 Mitglieder am Freitag, dem 8. Jänner 2027, schriftlich das Verlangen einer Sitzung stellen, der Bürgermeister am 15. Jänner 2027 einberuft und die Sitzung am 22. Jänner 2027 stattfindet?
    **Antwort:** Ja. Die Einberufung ist innerhalb einer Woche erfolgt (§ 20 Abs 1 Innsbrucker Stadtrecht 1975), und der Sitzungstag liegt innerhalb von zwei Wochen nach dem Einlangen. -/
theorem frage_innsbruck_verlangen_einberufung :
    Sitzung.verlangteEinberufung ⟨2027, 1, 8⟩ 14 ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 22⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Kann der Gemeinderat in Innsbruck (Tirol) die Auflösung beschließen, wenn sie nicht auf der Tagesordnung steht, aber alle Stimmenden zustimmen?
    **Antwort:** Nein. Die Auflösung ist nur zulässig, wenn sie auf der in der Einladung bekanntgegebenen Tagesordnung steht (§ 20a Abs 5 Satz 2). Ein anderer Gegenstand ohne Tagesordnung braucht dagegen nur die Zustimmung von zwei Dritteln der anwesenden Mitglieder (§ 20a Abs 5 Satz 1). -/
theorem frage_innsbruck_aufloesung_tagesordnung :
    Sitzung.aufloesungZurAbstimmungW false = .nein ∧ Sitzung.zusatzZurAbstimmungW false 30 30 = .ja := by
  decide +kernel

/-- **Frage:** Kann in Innsbruck (Tirol) der Stadtsenat nach dem Anspruch der Wählergruppe auf die fünfte weitere Stelle nur vier weitere Mitglieder haben?
    **Antwort:** Nein. Mit Anspruch auf die fünfte Stelle sind fünf oder sechs weitere Mitglieder vorgesehen (§ 11 lit a). -/
theorem frage_innsbruck_stadtsenat_fuenfter :
    Gemeinderat.weitereStadtraeteW .fuenfterWeiterer 4 = .nein ∧ Gemeinderat.weitereStadtraeteW .fuenfterWeiterer 5 = .ja := by
  decide +kernel

/-- **Frage:** Darf ein Kind mit besonderen Erziehungsansprüchen in Steiermark in einen Heilpädagogischen Kindergarten aufgenommen werden, wenn ein Platz frei und der Besuch zumutbar ist, aber noch kein rechtskräftiger Bescheid nach dem Steiermärkischen Behindertengesetz vorliegt?
    **Antwort:** Nein. Der Bescheid ist für diese Kinder eine Voraussetzung (§ 2 Abs 2 des Organisationsstatuts). Liegt er vor, steht der Aufnahme nichts entgegen; entscheiden muss der Erhalter (§ 2 Abs 3). -/
theorem frage_stmk_bescheid_fehlt :
    Organisation.keinAufnahmehindernisW .ja true true false false = .nein ∧
      Organisation.keinAufnahmehindernisW .ja true true true false = .ja := by
  decide +kernel

/-- **Frage:** Darf der Erhalter eines Heilpädagogischen Kindergartens in Steiermark Kindergartenpädagoginnen ohne Sonderausbildung befristet einsetzen, obwohl eine Sonderkindergartenpädagogin zur Verfügung steht?
    **Antwort:** Nein. Die befristete Verwendung setzt voraus, dass keine Sonderpädagogin zur Verfügung steht (§ 4 Abs 2 Satz 1), und braucht die Bewilligung der Landesregierung. -/
theorem frage_stmk_befristet_verfuegbar :
    Organisation.befristetW true false = .nein := by
  decide +kernel

/-- **Frage:** Reichen in Steiermark sieben Stunden ärztliches Fachpersonal im Monat für eine kooperative Gruppe?
    **Antwort:** Nein, nach der hier gewählten Lesart. Das Kontingent sind sechs Stunden im Monat (§ 6 Abs 1 lit a des Organisationsstatuts). Das Modell liest es als Höchstmenge; der Text sagt das nicht ausdrücklich. -/
theorem frage_stmk_aerztlich_monat :
    Organisation.innerhalbKontingentW .kooperativ .arzt 6 .monat = .ja ∧
      Organisation.innerhalbKontingentW .kooperativ .arzt 7 .monat = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.StadtrechteRest
