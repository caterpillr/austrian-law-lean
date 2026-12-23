import AustrianLawLean.KatFG.Einsatzkraefte
import AustrianLawLean.KatFG.Landesmittel
import AustrianLawLean.KatFG.Verteilung

/-!
# Fragen: Katastrophenfonds

Beispielfragen an die Module `KatFG.Verteilung`, `KatFG.Einsatzkraefte` und `KatFG.Landesmittel`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung vom
13. Dezember 2026. Das Katastrophenfondsgesetz regelt nach VwGH 2006/17/0381 nur die Bereitstellung der Mittel durch den Bund, nicht die Vergabe durch die Länder; einen Anspruch eines Geschädigten regelt es nach dem Modell nicht (Anwendung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Katastrophenfonds

/-! ## Katastrophenfonds: Hilfe für Einsatzkräfte, Schäden und Landesstraßen -/

open KatFG.Einsatzkraefte in
/-- **Frage:** Ein Arbeitnehmer eines privaten Betriebs ist als Mitglied einer anerkannten Einsatzorganisation bei einem Hochwasser mit mehr als 100 Personen im Einsatz, die Schadenslage dauert zehn Stunden, er selbst
    war neun Stunden durchgehend im Einsatz. Kann das Land für diesen Tag vom Katastrophenfonds 200 Euro bekommen, wenn es dem Betrieb das Entgelt abgilt?
    **Antwort:** Ja, nach § 3 Z 3 lit b KatFG betragen die Fondsmittel pauschal 200 Euro je Dienstnehmer und Tag, wenn der Dienstnehmer bei einem Großschadensereignis zumindest acht Stunden durchgehend eingesetzt war. Das setzt voraus, dass das Schadensereignis ab dem 1. September 2019 liegt (§ 7 Abs 2i) und dass „mehr als 100 Personen insgesamt notwendig im Einsatz“ im Sinn des Gesetzes zutrifft. Was das Land dem Betrieb tatsächlich zahlt, regelt das Gesetz nicht. -/
theorem frage_entgeltfortzahlung_hochwasser :
    zuschussCent [{ art := .grossschadensereignis, lage := ⟨600, 150⟩, eigeneDauerMinuten := 540, anerkannteOrganisation := true,
                    dienstgeber := .privat, ereignis := ⟨2026, 6, 1⟩ }] = some 20000 ∧
    zuschussfaehigAm { beispielTag with ereignis := ⟨2019, 8, 31⟩ } = none ∧
    zuschussfaehigAm { beispielTag with ereignis := ⟨2019, 9, 1⟩ } = some true := by decide

open KatFG.Einsatzkraefte in
/-- **Frage:** Dieselbe Lage, aber der Dienstnehmer arbeitet bei einer Gemeinde. Gibt es dann Fondsmittel für die Entgeltfortzahlung?
    **Antwort:** Nein, nach § 3 Z 3 lit b KatFG sind Abgeltungen an Dienstgeber, die Gebietskörperschaften sind, ausgenommen (ebenso Unternehmen im überwiegenden Eigentum von Gebietskörperschaften). -/
theorem frage_gemeinde_als_dienstgeber :
    zuschussCent [{ art := .grossschadensereignis, lage := ⟨600, 150⟩, eigeneDauerMinuten := 540, anerkannteOrganisation := true,
                    dienstgeber := .gebietskoerperschaft, ereignis := ⟨2026, 6, 1⟩ }] = some 0 := by decide

open KatFG.Einsatzkraefte in
/-- **Frage:** Ein Bergretter war sieben Stunden und 59 Minuten durchgehend im Einsatz. Gibt es 200 Euro Pauschale?
    **Antwort:** Nein (bei anerkannter Einsatzorganisation, privatem Dienstgeber und Ereignis ab dem 1. September 2019), § 3 Z 3 lit b KatFG verlangt „zumindest acht Stunden durchgehend“; 479 Minuten sind zu wenig, 480 Minuten genügen (`grenze_acht_stunden`). -/
theorem frage_bergrettung_knapp :
    zuschussCent [{ art := .bergrettung, lage := ⟨0, 0⟩, eigeneDauerMinuten := 479, anerkannteOrganisation := true, dienstgeber := .privat,
                    ereignis := ⟨2026, 6, 1⟩ }] = some 0 ∧
    zuschussCent [{ art := .bergrettung, lage := ⟨0, 0⟩, eigeneDauerMinuten := 480, anerkannteOrganisation := true, dienstgeber := .privat,
                    ereignis := ⟨2026, 6, 1⟩ }] = some 20000 := by decide

open KatFG.Verteilung in
/-- **Frage:** Ein Landwirt hat durch Hagel Schäden an seinen Kulturen, die Hagelversicherung wäre möglich gewesen. Kann das Land für ihn eine Beihilfe aus dem Katastrophenfonds geltend machen?
    **Antwort:** Nein, nach § 3 Z 3 lit a KatFG sind Hagel- und Frostschäden an landwirtschaftlichen Kulturen nicht anzuerkennen, soweit sie versicherbar gewesen sind; das gilt, auch wenn offen ist, ob der Schaden
    außergewöhnlich war. Hier ist unterstellt, dass das Land die Versicherbarkeit bejaht. Einen Anspruch des Landwirts regelt das Gesetz nicht; das ist eine Anwendung von VwGH 2006/17/0381, dessen Rechtssatz das HWG 2005 betrifft. -/
theorem frage_hagel_versicherbar :
    anerkennung .hagel true .ja .offen = .nichtAnzuerkennen := by decide

open KatFG.Verteilung in
/-- **Frage:** Ein Land zahlt einem Betroffenen nach einem Hochwasser eine Beihilfe von 1 000 Euro. Darf der Katastrophenfonds dem Land 700 Euro dazugeben (die Beihilfe fällt unter § 3 Z 3 lit a)?
    **Antwort:** Nein, nach § 3 Z 3 lit a KatFG dürfen die Fondsmittel im einzelnen Schadensfall 60 vH der Beihilfe des Landes nicht übersteigen, das sind höchstens 600 Euro. -/
theorem frage_sechzig_prozent :
    zuschussInnerhalbGrenze 60000 100000 = true ∧ zuschussInnerhalbGrenze 70000 100000 = false := by decide

open KatFG.Landesmittel in
/-- **Frage:** Das Burgenland hat für die Beseitigung der Schäden eines Schadensjahres an übertragenen Landesstraßen insgesamt 500 000 Euro ausgegeben (alle Schäden seit 2005 entstanden; gleich, in welchen Jahren die Ausgaben getätigt wurden). Wie viel zahlt der Katastrophenfonds für diese Schäden?
    **Antwort:** 46 000 Euro: Der Sockelbetrag des Burgenlands beträgt 3,4 vH von 12 Millionen Euro, das sind 408 000 Euro; er bezieht sich auf die Ausgaben für die Schäden **eines** Jahres, unabhängig davon, in welchen Jahren die Ausgaben getätigt werden (§ 5a Abs 3 letzter Satz). Die Bemessungsgrundlage sind die übersteigenden 92 000 Euro, und die Fondsmittel betragen nach
    § 5a Abs 2 KatFG 50 vH davon. Das setzt voraus, dass die Mittel von 10 Millionen Euro reichen (sonst werden die Ersätze gekürzt, § 5a Abs 4). Fielen die 500 000 Euro für Schäden mehrerer Jahre an, gälte der Sockel für jedes Schadensjahr gesondert. -/
theorem frage_landesstrassen_burgenland :
    ersatz .burgenland 50000000 = 4600000 := by decide

open KatFG.Landesmittel in
/-- **Frage:** Wien hat keinen Sockelbetrag. Zahlt der Fonds dann auch bei kleinen Schäden an übertragenen Landesstraßen?
    **Antwort:** Ja, was die Höhe betrifft, wenn der Schaden „außergewöhnlich“ ist (§ 5a Abs 1; ob ein kleiner Schaden außergewöhnlich ist, ist eine Wertung, die das Modell nicht trifft): Nach § 5a Abs 3 KatFG hat Wien 0,0 vH Sockelanteil; jeder Euro Ausgaben ist Bemessungsgrundlage, der Fonds ersetzt davon 50 vH, wenn der Schaden ab 1. Jänner 2005 entstanden und die Straße seit 1. April
    2002 übertragen ist. Bei Ausgaben von 1 000 Euro sind das 500 Euro, sofern die Mittel von 10 Millionen Euro reichen. -/
theorem frage_wien_ohne_sockel :
    ersatz .wien 100000 = 50000 := by decide

end AustrianLawLean.Fragen.Katastrophenfonds
