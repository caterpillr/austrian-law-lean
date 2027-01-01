import AustrianLawLean.AMG.Pruefungsteilnehmer
import AustrianLawLean.AMG.Bestand
import AustrianLawLean.AMG.Gebrauchsinformation
import AustrianLawLean.AMG.Kennzeichnung

/-!
# Fragen: Klinische Prüfung, Beipackzettel und alte Packungen

Beispielfragen an die Module zu §§ 16 bis 49a AMG. Die Antworten gelten im Modell (siehe Dateikopf der Module); die Verordnung (EU) Nr. 536/2014 über klinische Prüfungen wird nur teilweise gerechnet. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KlinischePruefung

open AustrianLawLean.AMG AustrianLawLean.AMG.Pruefungsteilnehmer AustrianLawLean.Grundlagen.Wertung

/-! ## Teilnahme an einer klinischen Prüfung -/

/-- **Frage:** Mein 15-jähriger Sohn versteht, worum es bei der Studie in Österreich geht. Darf ich für ihn allein einwilligen? **Antwort:** Nein, wer entscheidungsfähig ist, muss auch selbst einwilligen, zusätzlich zur Einwilligung des gesetzlichen Vertreters (§ 39 Abs 1 AMG). Lassen Sie sich und Ihr Kind vom Prüfer aufklären, auch schriftlich über die Verarbeitung der Daten, in die man eigens einwilligt (§ 41 Abs 1). Fragen Sie, ob das Bundesamt für Sicherheit im Gesundheitswesen die Prüfung genehmigt hat; ohne Genehmigung darf sie nicht beginnen (§ 31 Abs 1). Für weitere Fragen muss der Sponsor eine Kontaktstelle zur Verfügung stellen (§ 42). -/
theorem amg_frage_kind_studie :
    teilnahmeZulaessig { kind with selbstEingewilligt := false } = .nein ∧ teilnahmeZulaessig kind = .offen := by
  decide

/-- **Frage:** Ich habe in Österreich einer klinischen Studie zugestimmt und will jetzt aussteigen. Darf ich das ohne Begründung? **Antwort:** Ja, Sie können die Einwilligung jederzeit widerrufen, ohne Nachteil und ohne Gründe (Art 28 Abs 3 Verordnung (EU) Nr. 536/2014). Sagen Sie es dem Prüfer und besprechen Sie, wie Ihre Behandlung weitergeht. Ihre bis dahin erhobenen Daten bleiben verwendbar (§ 41 Abs 2 AMG). -/
theorem amg_frage_aussteigen : widerrufMoeglich .teilnehmer false true = .ja ∧ widerrufWirktZurueck true = .nein := by
  decide

/-- **Frage:** Ich bin aus einer Studie in Österreich ausgestiegen. Muss man meine Studiendaten löschen? **Antwort:** Nein, das Recht auf Löschung und das Recht auf Datenübertragung sind hier ausgeschlossen (§ 41 Abs 2 AMG). Darüber hätte man Sie vor Ihrer Einwilligung aufklären müssen. Für Auskunft und andere Datenschutzrechte wenden Sie sich an den Prüfer oder die Kontaktstelle (§ 42). -/
theorem amg_frage_daten_loeschen : rechtAusgeschlossen .loeschung = .ja ∧ rechtAusgeschlossen .uebertragung = .ja ∧ rechtAusgeschlossen .anderes = .offen := by
  decide

/-- **Frage:** Bekomme ich Schadenersatz aus einer Versicherung, wenn mich die Behandlung in einer Studie in Österreich krank macht und niemand etwas falsch gemacht hat? **Antwort:** Ja, der Sponsor muss eine Personenschadenversicherung haben, die ohne Rücksicht auf Verschulden deckt (§ 40 Abs 1 AMG); Schäden am Erbmaterial der Keimbahn sind ausgenommen. Sie selbst sind anspruchsberechtigt und können an Ihrem allgemeinen Gerichtsstand klagen (§ 40 Abs 2). Fragen Sie den Prüfer nach Versicherer und Polizze und melden Sie den Schaden dort. Eine Versicherungssumme nennt das Gesetz nicht. -/
theorem amg_frage_versicherung : versicherungDeckungspflicht ⟨true, .ja, false⟩ = .ja ∧ versicherungDeckungspflicht ⟨true, .ja, true⟩ = .nein := by
  decide

/-- **Frage:** Ich leiste gerade meinen Grundwehrdienst und möchte an einer klinischen Prüfung in Österreich teilnehmen. Geht das? **Antwort:** Nein, an Personen im Präsenzdienst darf keine klinische Prüfung durchgeführt werden (§ 39 Abs 3 AMG). Wenden Sie sich nach dem Dienst an das Studienzentrum. Nehmen Sie schon teil und beginnt erst dann Ihr Dienst, endet die Prüfung für Sie; schadet sofortiges Absetzen, muss der Sponsor das Mittel weiter bereitstellen (§ 39 Abs 5). Für den Zivildienst sagt das Gesetz nichts. -/
theorem amg_frage_grundwehrdienst :
    teilnahmeZulaessig { erwachsen with dienst := .praesenzdienst } = .nein ∧ teilnahmeZulaessig { erwachsen with dienst := .zivildienst } = .offen := by
  decide

/-- **Frage:** Kann man mir als Teilnehmerin einer Studie in Österreich das Prüfmedikament oder Untersuchungen in Rechnung stellen? **Antwort:** Nein, durch die Teilnahme dürfen Ihnen keine Kosten entstehen (§ 46 Abs 3 AMG). Bekommen Sie eine Rechnung, wenden Sie sich an den Prüfer oder die Kontaktstelle des Sponsors (§ 42). -/
theorem amg_frage_kosten_studie : kostenTeilnehmerZulaessig 5000 = .nein ∧ kostenTeilnehmerZulaessig 0 = .ja := by
  decide

/-! ## Packung und Beipackzettel -/

open AMG.Bestand in
/-- **Frage:** Der Beipackzettel eines Medikaments wurde 2026 geändert. Darf meine Apotheke in Österreich noch die alten Packungen mit Verfalldatum 2028 verkaufen? **Antwort:** Ja, bis zum Verfalldatum, wenn das aus Gründen der Arzneimittelsicherheit vertretbar ist (§ 25a Abs 1 AMG). Ist es nicht vertretbar, müssen die alten Packungen aus dem Verkehr. Für Parallelimporteure gilt anderes: Sie haben Änderungen binnen einem Jahr umzusetzen (§ 25a Abs 2). -/
theorem amg_frage_alte_packungen :
    alteVersionInVerkehr ⟨2027, 1, 1⟩ ⟨2028, 6, 30⟩ .ja = .ja ∧ alteVersionInVerkehr ⟨2027, 1, 1⟩ ⟨2028, 6, 30⟩ .nein = .nein ∧
    alteVersionInVerkehr ⟨2029, 1, 1⟩ ⟨2028, 6, 30⟩ .ja = .nein := by
  decide

open AMG.Gebrauchsinformation in
/-- **Frage:** Ich bin blind. Muss mir der Hersteller den Beipackzettel eines 2020 in Österreich zugelassenen Medikaments in einem lesbaren Format geben, wenn ich selbst darum bitte? **Antwort:** Das ist offen, der Text nennt das Ersuchen einer Patientenorganisation, nicht das einer einzelnen Person (§ 16c Abs 1 AMG). Bitten Sie eine Patientenorganisation für Blinde, beim Zulassungsinhaber darum zu ersuchen; dann muss er das Format bereitstellen. Die genehmigte Gebrauchsinformation veröffentlicht das Bundesamt für Sicherheit im Gesundheitswesen auch in seinem Internetportal (§ 27 Abs 5). Name und Stärke stehen bei zugelassenen Mitteln in Braille-Schrift auf der Außenverpackung, außer bei radioaktiven (§ 17 Abs 4 und 6). -/
theorem amg_frage_beipackzettel_blind :
    formatPflicht .einzelperson ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen ∧ formatPflicht .patientenorganisation ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    Kennzeichnung.brailleNoetig .zugelassen true false = .ja ∧ Kennzeichnung.brailleNoetig .zugelassen true true = .nein := by
  decide

end AustrianLawLean.Fragen.KlinischePruefung
