import AustrianLawLean.SPG.Amtsgebaeude
import AustrianLawLean.SPG.Aufschub
import AustrianLawLean.SPG.Aufzeichnungen
import AustrianLawLean.SPG.Fahndung
import AustrianLawLean.SPG.GefaehrlicherAngriff
import AustrianLawLean.SPG.Gefahrenabwehr
import AustrianLawLean.SPG.Hilfeleistung
import AustrianLawLean.SPG.RechteBetroffener
import AustrianLawLean.SPG.Ueberwachungsgebuehren

/-!
# Fragen: Was die Polizei tun muss und welche Rechte Sie dabei haben

Beispielfragen zu den §§ 1 bis 34 SPG. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeiAufgaben

open AustrianLawLean.Grundlagen.Wertung.Wertung

open SPG.RechteBetroffener in
/-- **Frage:** Muss Ihnen ein Polizist seine Dienstnummer sagen? **Antwort:** Ja, wenn er gegen Sie einschreitet und Sie danach fragen. In Österreich gilt das auch bei der Verkehrskontrolle. Schreiten mehrere Polizisten ein, kann auch ihr Kommandant die Auskunft geben. Seinen Namen muss ein Polizist nicht nennen. Solange die Auskunft den Einsatz gefährden würde, darf er damit warten. -/
theorem frage_dienstnummer :
    Amtshandlung.recht ⟨.sicherheitspolizei, ja, true, nein⟩ .dienstnummerErfahren = ja ∧ Amtshandlung.dienstnummerNachRichtlinie ⟨.strassenpolizei, ja, true, nein⟩ = ja ∧
    Amtshandlung.dienstnummerNachRichtlinie ⟨.strassenpolizei, ja, false, nein⟩ = nein ∧ Amtshandlung.recht ⟨.sicherheitspolizei, ja, true, ja⟩ .dienstnummerErfahren = nein ∧ Form.nurName.genuegt = nein := by decide

open SPG.RechteBetroffener in
/-- **Frage:** Dürfen Sie jemanden dazuholen, wenn die Polizei gegen Sie einschreitet? **Antwort:** Ja. Handelt die Polizei nach dem Sicherheitspolizeigesetz, dürfen Sie in Österreich eine Vertrauensperson beiziehen, solange das den Einsatz nicht gefährdet. Bei einer Verkehrskontrolle gibt Ihnen dieses Gesetz das Recht nicht; ob es ein anderes gibt, ist hier nicht geprüft. Haben Sie ein solches Recht, muss die Polizei Sie bei einer Festnahme, einer Hausdurchsuchung und bestimmten Durchsuchungen von Personen (§ 40 Abs 4 SPG) sofort darauf hinweisen. Sonst muss sie es, sobald die Amtshandlung voraussichtlich länger als eine Stunde dauert. -/
theorem frage_vertrauensperson_bei_amtshandlung :
    Amtshandlung.recht ⟨.sicherheitspolizei, ja, false, nein⟩ .vertrauenspersonBeiziehen = ja ∧ Amtshandlung.recht ⟨.sicherheitspolizei, ja, false, ja⟩ .vertrauenspersonBeiziehen = nein ∧
    Amtshandlung.recht ⟨.strassenpolizei, ja, false, nein⟩ .vertrauenspersonBeiziehen = nein ∧ mussHinweisen ja .festnahme = ja ∧ mussHinweisen ja .hausdurchsuchung = ja ∧ mussHinweisen ja .koerperdurchsuchung = ja ∧ mussHinweisen ja (.andere 60) = nein ∧ mussHinweisen ja (.andere 61) = ja := by decide

open SPG.Fahndung in
/-- **Frage:** Müssen Sie 24 Stunden warten, bevor die Polizei nach einem vermissten Menschen sucht? **Antwort:** Nein, eine solche Wartezeit gibt es in Österreich im Sicherheitspolizeigesetz nicht. Die Polizei muss suchen, sobald jemand abgängig ist und Selbstmord, eine Gewalttat oder ein Unfall zu befürchten ist. Sie muss auch suchen, wenn jemand wegen einer psychischen Beeinträchtigung hilflos ist oder andere ernstlich gefährdet, und bei bestimmten Ersuchen wegen Minderjähriger. Dass jemand bloß nicht erreichbar ist, genügt für diese Pflicht nicht. Melden Sie sich also gleich und sagen Sie, warum Sie sich sorgen. -/
theorem frage_vermisst_24_stunden :
    ({ beispielOhneGrund with abgaengig := true, schlimmesZuBefuerchten := ja } : Gesuchter).fahndung = ja ∧ ({ beispielOhneGrund with abgaengig := true } : Gesuchter).fahndung = nein ∧ ({ beispielOhneGrund with abgaengig := true, schlimmesZuBefuerchten := offen } : Gesuchter).fahndung = offen ∧
    ({ beispielOhneGrund with psychischBeeintraechtigt := ja, hilflos := ja } : Gesuchter).fahndung = ja ∧ ({ beispielOhneGrund with psychischBeeintraechtigt := ja, gefaehrdetAndere := ja } : Gesuchter).fahndung = ja ∧
    ({ beispielOhneGrund with ersuchenFuerMinderjaehrigen := true } : Gesuchter).fahndung = ja := by decide

open SPG.Aufzeichnungen in
/-- **Frage:** Darf die Polizei Sie mit einer Körperkamera filmen? **Antwort:** Ja, wenn sie Befehle gibt oder Zwang anwendet, offen filmt und das vorher ankündigt. Der Eingriff muss in Österreich auch verhältnismäßig sein. Für heimliche Aufnahmen gilt diese Erlaubnis nicht. -/
theorem frage_koerperkamera :
    Einsatz.darfFilmen ⟨true, true, true, ja, false⟩ = ja ∧ Einsatz.darfFilmen ⟨true, true, false, ja, false⟩ = nein ∧ Einsatz.darfFilmen ⟨false, true, true, ja, false⟩ = nein ∧
    Einsatz.darfFilmen ⟨true, false, true, ja, false⟩ = nein ∧ Einsatz.darfFilmen ⟨true, true, true, nein, false⟩ = nein := by decide

open SPG.Aufzeichnungen in
/-- **Frage:** Sie wollen die Aufnahme der Polizeikamera als Beweis. Wie lange haben Sie Zeit? **Antwort:** Für eine Beschwerde gegen Befehl oder Zwang der Polizei haben Sie in Österreich nur sechs Wochen, gerechnet ab dem Tag, an dem Sie von der Rechtsverletzung erfahren; sie geht an das Landesverwaltungsgericht. Die Aufnahme muss die Polizei nach sechs Monaten löschen, wenn bis dahin kein Rechtsschutzverfahren begonnen hat. Ab wann diese sechs Monate laufen, sagt das Gesetz nicht ausdrücklich; das Modell rechnet ab der Aufnahme. Eine Aufnahme vom 10. Jänner 2026 wäre dann ab 11. Juli 2026 zu löschen. Erfahren Sie erst spät von der Rechtsverletzung, kann die Aufnahme schon gelöscht sein, obwohl Sie sich noch beschweren können. -/
theorem frage_koerperkamera_beweis :
    mussLoeschen ⟨2026, 1, 10⟩ .keines ⟨2026, 7, 10⟩ = false ∧ mussLoeschen ⟨2026, 1, 10⟩ .keines ⟨2026, 7, 11⟩ = true ∧ mussLoeschen ⟨2026, 1, 10⟩ (.laeuft ⟨2026, 2, 15⟩) ⟨2026, 12, 1⟩ = false ∧ mussLoeschen ⟨2026, 1, 10⟩ (.laeuft ⟨2026, 8, 1⟩) ⟨2026, 12, 1⟩ = true ∧
    Grundlagen.Datum.plusTage ⟨2026, 7, 1⟩ 42 = ⟨2026, 8, 12⟩ ∧ mussLoeschen ⟨2026, 1, 10⟩ (.laeuft ⟨2026, 8, 12⟩) ⟨2026, 8, 12⟩ = true := by
  decide +kernel

open SPG.Hilfeleistung in
/-- **Frage:** Muss die Polizei helfen, wenn jemand verletzt ist und die Rettung noch nicht da ist? **Antwort:** Ja, bis die Rettung übernimmt. In Österreich darf sie dafür auch in fremde Rechte eingreifen, etwa eine Tür aufbrechen, wenn das nötig und verhältnismäßig ist und der drohende Schaden deutlich größer ist. Lehnt der Verletzte die Hilfe wirksam ab, endet die Pflicht. -/
theorem frage_polizei_erste_hilfe :
    Lage.hilfspflicht ⟨ja, .rettungswesen, nein, false⟩ = ja ∧ Lage.hilfspflicht ⟨ja, .rettungswesen, nein, true⟩ = nein ∧ Lage.hilfspflicht ⟨ja, .rettungswesen, ja, false⟩ = nein ∧
    Eingriff.erlaubt ⟨ja, ja, ja, ja, nein, false, nein⟩ = ja ∧ Eingriff.erlaubt ⟨ja, nein, ja, ja, nein, false, nein⟩ = nein := by decide

open SPG.Gefahrenabwehr in
/-- **Frage:** Haben Sie einen Anspruch darauf, dass die Polizei Sie schützt? **Antwort:** In der Regel nicht schon nach dem Sicherheitspolizeigesetz. Danach muss die Polizei gefährliche Angriffe zwar beenden, Sie können das aber meist nicht als eigenes Recht einfordern. Anders ist es in Österreich, wenn ein Grundrecht wie das Recht auf Leben den Schutz verlangt. Rufen Sie bei Gefahr jedenfalls 133 oder 112. -/
theorem frage_anspruch_auf_schutz :
    schutzanspruch .nurSpg = offen ∧ schutzanspruch (.grundrecht ja) = ja ∧ Einsatz.mussBeenden ⟨ja, nein, ja⟩ = ja := by decide

open SPG.Aufschub in
/-- **Frage:** Die Polizei hat bewusst gewartet, um eine Bande zu fassen, und Sie wurden dabei bestohlen. Bekommen Sie Ersatz? **Antwort:** Ja, wenn sie den Schaden hätte verhindern können. Dann haftet in Österreich der Bund, auch wenn die Polizei warten durfte. Hat sie den Diebstahl bloß übersehen, hilft Ihnen diese Regel nicht. -/
theorem frage_polizei_wartet_ersatz :
    bundHaftet ja ja = ja ∧ bundHaftet nein ja = nein ∧ bundHaftet ja nein = nein := by decide

open SPG.Ueberwachungsgebuehren in
/-- **Frage:** Müssen Sie zahlen, wenn die Polizei Ihre Veranstaltung überwacht? **Antwort:** Ja, wenn die Behörde die Überwachung mit Bescheid anordnet oder bewilligt und Sie Eintritt verlangen, damit verdienen wollen oder nicht jeden hineinlassen. Ein offenes Fest ohne Eintritt und ohne Erwerbszweck kostet in Österreich keine solche Gebühr. Anerkannte Kirchen, politische Parteien und ausländische Vertretungen sind befreit, ebenso der Schutz von Verfassungsorganen und Vertretern anderer Staaten. Hat jemand anderer die Überwachung beantragt oder verschuldet, zahlt diese Person. -/
theorem frage_veranstaltung_polizeigebuehr :
    Vorhaben.gebuehr ⟨.anderer, true, nein, true, true, false⟩ = ja ∧ Vorhaben.gebuehr ⟨.anderer, true, ja, false, true, false⟩ = ja ∧ Vorhaben.gebuehr ⟨.anderer, true, nein, false, false, false⟩ = ja ∧
    Vorhaben.gebuehr ⟨.anderer, true, nein, false, true, false⟩ = nein ∧ Vorhaben.gebuehr ⟨.anderer, false, nein, true, true, false⟩ = nein ∧ Vorhaben.gebuehr ⟨.politischePartei, true, ja, true, false, false⟩ = nein ∧
    Vorhaben.gebuehr ⟨.anerkannteKirche, true, ja, true, false, false⟩ = nein ∧ Vorhaben.gebuehr ⟨.auslaendischeVertretung, true, ja, true, false, false⟩ = nein ∧ Vorhaben.gebuehr ⟨.anderer, true, ja, true, false, true⟩ = nein ∧
    zahlt false nein .veranstalter = ja ∧ zahlt true nein .antragsteller = ja ∧ zahlt true nein .veranstalter = nein ∧ zahlt false ja .verursacher = ja ∧ zahlt false ja .veranstalter = nein := by decide

open SPG.Amtsgebaeude in
/-- **Frage:** Dürfen Sie eine Waffe in ein Gebäude der Landespolizeidirektion oder des Innenministeriums mitnehmen? **Antwort:** Nein. Sie müssen sie in Österreich beim Betreten abgeben. Als Waffe zählt jeder besonders gefährliche Gegenstand, mit dem man andere bedrohen kann, also auch ein großes Messer. Verweigern Sie die Kontrolle, werden Sie weggewiesen; versäumen Sie deshalb einen Pflichttermin, etwa eine Ladung, gelten Sie in der Regel als unentschuldigt. -/
theorem frage_waffe_polizeigebaeude :
    darfWaffeMitnehmen .besucher nein = nein ∧ mussAbgeben .besucher nein = ja ∧ Lage.erlaubt ⟨true, true, false, false, nein⟩ .wegweisen = ja ∧ unentschuldigtSaeumig true true false = ja := by decide

open SPG.GefaehrlicherAngriff in
/-- **Frage:** Gilt Cannabis für den eigenen Gebrauch als „gefährlicher Angriff“, gegen den die Polizei nach dem Sicherheitspolizeigesetz vorgeht? **Antwort:** Nein, soweit es nur um Kauf oder Besitz für Sie selbst geht. Weitergabe zählt dazu, beim Anbau für sich selbst ist es offen. Strafbar kann der Besitz in Österreich trotzdem sein; dann ermittelt die Polizei nach der Strafprozessordnung. -/
theorem frage_cannabis_gefaehrlicher_angriff :
    gefaehrlicherAngriff ⟨.suchtmittelgesetz true ja, ja, ja, .vonAmtsWegen⟩ .bedrohung = nein ∧ gefaehrlicherAngriff ⟨.suchtmittelgesetz false nein, ja, ja, .vonAmtsWegen⟩ .bedrohung = ja ∧ gefaehrlicherAngriff ⟨.suchtmittelgesetz false ja, ja, ja, .vonAmtsWegen⟩ .bedrohung = offen := by decide

end AustrianLawLean.Fragen.PolizeiAufgaben
