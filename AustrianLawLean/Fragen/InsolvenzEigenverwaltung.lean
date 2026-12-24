import AustrianLawLean.IO.Insolvenzkonzern
import AustrianLawLean.IO.SanierungsplanAntrag
import AustrianLawLean.IO.SanierungsplanGesellschafter
import AustrianLawLean.IO.SanierungsplanNichtigkeit
import AustrianLawLean.IO.SanierungsplanVermoegen
import AustrianLawLean.IO.Sanierungsverwalter

/-!
# Fragen zum Sanierungsverfahren, zur Eigenverwaltung und zum Scheitern des Plans

§§ 157g bis 180c IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzEigenverwaltung

open _root_.AustrianLawLean.IO

/-- **Frage:** Meine GmbH ist zahlungsunfähig. Kann ich sie im Insolvenzverfahren selbst weiterführen?
    **Antwort:** Ja, wenn Sie das vor der Eröffnung beantragen und den Gläubigern mindestens 30 Prozent in höchstens zwei Jahren anbieten (§ 169 Insolvenzordnung). Beilegen müssen Sie ein genaues Vermögensverzeichnis, eigenhändig unterschrieben und mit der Erklärung, dass Sie es auch vor Gericht bestätigen, eine Übersicht über Vermögen und Schulden, einen Finanzplan für 90 Tage, eine Liste der Gläubiger und anderer Beteiligter und die letzten Jahresabschlüsse. Im Antrag muss stehen, woher das Geld für die Quote kommt, wie viele Beschäftigte Sie haben und wie Sie die Firma sanieren wollen. Fehlt etwas, gibt Ihnen das Gericht eine kurze Frist zum Nachbessern; warten Sie aber nicht zu lange, denn bei Zahlungsunfähigkeit müssen Sie den Antrag ohne Zögern stellen, in der Regel spätestens nach 60 Tagen (§ 69). Ein Sanierungsverwalter beaufsichtigt Sie. -/
theorem frage_selbst_weiterfuehren :
    let e := fun vorher a => Eigenverwaltung.ueberAntrag .juristischePerson vorher a Eigenverwaltung.beilagenVollstaendig
    e true Sanierung.antragVollstaendig false = .eigenverwaltung ∧ e false Sanierung.antragVollstaendig false = .keineEigenverwaltung ∧ e true { Sanierung.antragVollstaendig with quotePromille := 299 } false = .verbesserungAuftragen ∧ e true { Sanierung.antragVollstaendig with mittelaufbringung := false } false = .verbesserungAuftragen ∧ e true { Sanierung.antragVollstaendig with finanzplan := false } true = .keineEigenverwaltung ∧
    Eigenverwaltung.ueberAntrag .juristischePerson true Sanierung.antragVollstaendig { Eigenverwaltung.beilagenVollstaendig with unterschrieben := false } false = .verbesserungAuftragen := by
  decide

/-- **Frage:** Ich führe mein Unternehmen im Sanierungsverfahren selbst. Darf ich weiter Ware bestellen und einen Kredit aufnehmen?
    **Antwort:** Ja, Ware für den laufenden Betrieb dürfen Sie bestellen, solange der Sanierungsverwalter nicht vorher widerspricht (§ 171 Insolvenzordnung). Für einen Kredit brauchen Sie seine Genehmigung, ebenso wenn Sie nach den Sonderregeln der Insolvenz von Verträgen zurücktreten oder Miet- und Arbeitsverträge kündigen. Schließen dürfen Sie das Unternehmen nur mit Bewilligung des Gerichts. Halten Sie sich nicht daran, kann Ihnen das Gericht die Eigenverwaltung nehmen (§ 170). -/
theorem frage_bestellen_und_kredit :
    Eigenverwaltung.darf false false .gewoehnlich = .besteht ∧ Eigenverwaltung.darf false true .gewoehnlich = .ausgeschlossen ∧ Eigenverwaltung.darf false false .darueberHinaus = .ausgeschlossen ∧ Eigenverwaltung.darf false false (.vertragLoesen .ja) = .ausgeschlossen ∧ Unternehmensfortfuehrung.schliessenOderOeffnen false = .ausgeschlossen ∧ Eigenverwaltung.entziehen .ja .nein .nein false = .besteht := by
  decide

/-- **Frage:** Ein Kunde ist im Sanierungsverfahren mit Eigenverwaltung und bestellt bei mir. Bekomme ich mein Geld?
    **Antwort:** Ja, eine normale Bestellung für den laufenden Betrieb ist eine Masseforderung und voll zu bezahlen, nicht nur mit der Quote (§ 174 Insolvenzordnung). Voraussetzung ist, dass der Sanierungsverwalter nicht vorher widersprochen hat. Geht das Geschäft über den gewöhnlichen Betrieb hinaus, lassen Sie sich seine Genehmigung schriftlich zeigen. Ganz sicher ist auch eine Masseforderung nicht: Reicht das Geld nicht einmal dafür, bekommen Sie weniger; Vorauskasse schützt besser. -/
theorem frage_lieferant :
    Eigenverwaltung.masseforderung false false .gewoehnlich = .besteht ∧ Eigenverwaltung.masseforderung false true .gewoehnlich = .nichtGeregelt ∧ Eigenverwaltung.masseforderung false false .darueberHinaus = .nichtGeregelt ∧ Eigenverwaltung.masseforderung true false .darueberHinaus = .besteht := by
  decide

/-- **Frage:** Mein Sanierungsplan ist nach drei Monaten noch nicht angenommen. Verliere ich jetzt die Firma?
    **Antwort:** Nein, aber die Eigenverwaltung: Nach 90 Tagen ohne Annahme muss das Gericht einen Masseverwalter einsetzen (§ 170 Insolvenzordnung). Das Sanierungsverfahren geht trotzdem weiter, und über Ihren Plan kann noch abgestimmt werden. Der Masseverwalter darf das Unternehmen dann aber auch verkaufen (§ 168). Drängen Sie deshalb auf eine Tagsatzung innerhalb der 90 Tage. -/
theorem frage_nach_90_tagen :
    Eigenverwaltung.zuSpaetAngenommen ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩ none = .nein ∧ Eigenverwaltung.zuSpaetAngenommen ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ none = .ja ∧ Eigenverwaltung.entziehen .nein .nein .ja false = .besteht ∧ Sanierungsverfahren.umbenennen (.planAbgelehnt true) = .nichtGeregelt ∧ Sanierungsverfahren.verwertungErlaubt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ none false = .besteht := by
  decide +kernel

/-- **Frage:** Ein Gläubiger hat gegen meine Firma den Konkurs beantragt. Kann daraus noch ein Sanierungsverfahren werden?
    **Antwort:** Ja, solange noch nicht eröffnet ist: Beantragen Sie sofort selbst die Eröffnung und legen Sie einen zulässigen Sanierungsplan mit mindestens 20 Prozent bei (§ 167 Insolvenzordnung). Der Plan muss für alle Ihre Schulden gelten, nicht nur für die dieses Gläubigers. Ist schon ein Konkursverfahren eröffnet, bleibt es dabei; einen Sanierungsplan können Sie aber auch dort noch vorschlagen (§ 140). Der Unterschied zählt: Eine GmbH wird durch das Konkursverfahren aufgelöst, durch das Sanierungsverfahren nicht. -/
theorem frage_glaeubigerantrag :
    Sanierungsverfahren.bezeichnung .juristischePerson true true true false = .sanierungsverfahren ∧ Sanierungsverfahren.bezeichnung .juristischePerson false false false false = .konkursverfahren ∧ Sanierung.sanierungsverfahrenEroeffenbar .zahlungsunfaehigkeit false true = false ∧ SanierungsplanAntrag.beantragen none ⟨2027, 6, 1⟩ .schuldner = .besteht := by
  decide

/-- **Frage:** Ich bin Gesellschafter einer OG. Sie hat einen Sanierungsplan mit 20 Prozent. Hafte ich privat noch für den Rest?
    **Antwort:** Nein, sobald das Gericht den Plan rechtskräftig bestätigt hat, haften auch Sie nur mehr für die 20 Prozent, solange der Plan pünktlich erfüllt wird (§§ 164, 156a Insolvenzordnung). Das gilt nicht, wenn der Plan etwas anderes sagt oder wenn Sie sich eigens verpflichtet haben, etwa als Bürge bei der Bank. Bis zur Rechtskraft haften Sie für alles. Ohne die Zustimmung aller Gesellschafter, die unbeschränkt haften, kommt der Plan gar nicht zustande. -/
theorem frage_og_gesellschafter :
    SanierungsplanGesellschafter.haftungCent 5000000 200 0 true (SanierungsplanGesellschafter.planWirktFuer false false .stellung) = some 1000000 ∧ SanierungsplanGesellschafter.haftungCent 5000000 200 0 false .ja = some 5000000 ∧ SanierungsplanGesellschafter.haftungCent 5000000 200 1000000 true (SanierungsplanGesellschafter.planWirktFuer false false .eigenesVersprechen) = some 4000000 ∧ SanierungsplanGesellschafter.planWirktFuer true false .stellung = .nein ∧ SanierungsplanGesellschafter.zustimmungLiegtVor .personengesellschaft [true, false] = .ausgeschlossen := by
  decide

/-- **Frage:** Mein Schuldner hat beim Sanierungsplan Vermögen verschwiegen. Kann ich den Rest meiner Forderung noch bekommen?
    **Antwort:** Ja, wenn der Plan durch Betrug zustande kam: Sie können innerhalb von drei Jahren ab der Rechtskraft der Bestätigung den Ausfall beim Insolvenzgericht einklagen (§§ 161, 162 Insolvenzordnung). Das geht nur, wenn Sie nicht mitgemacht haben und es ohne eigenes Verschulden nicht früher sagen konnten. Wird er innerhalb von zwei Jahren nach der Bestätigung rechtskräftig wegen betrügerischer Krida verurteilt, fällt der Nachlass für alle Gläubiger weg (§ 158). Die schon bezahlte Quote dürfen Sie behalten. Sichern Sie Beweise, und lassen Sie sich vor der Klage beraten. -/
theorem frage_vermoegen_verschwiegen :
    SanierungsplanNichtigkeit.ausfallKlagen ⟨2024, 9, 13⟩ ⟨2027, 9, 13⟩ .ja .nein SanierungsplanNichtigkeit.ahnungslos = .besteht ∧ SanierungsplanNichtigkeit.ausfallKlagen ⟨2024, 9, 13⟩ ⟨2027, 9, 14⟩ .ja .nein SanierungsplanNichtigkeit.ahnungslos = .ausgeschlossen ∧ SanierungsplanNichtigkeit.ausfallCent 1000000 200 = 800000 ∧ SanierungsplanNichtigkeit.nichtig .schuldner ⟨2025, 6, 2⟩ (some ⟨2027, 6, 2⟩) = .ja ∧ SanierungsplanNichtigkeit.teilnahmeCent 1000000 200000 .vorDemPlan = some 800000 := by
  decide +kernel

/-- **Frage:** Eine Firma hat mir nach ihrem Sanierungsplan die halbe Quote gezahlt und ist jetzt wieder insolvent. Muss ich das Geld zurückgeben, und wie viel kann ich noch anmelden?
    **Antwort:** Nein, was Sie gutgläubig bekommen haben, behalten Sie (§ 163 Insolvenzordnung). Mit der halben Quote gilt die halbe ursprüngliche Schuld als bezahlt. Die andere Hälfte melden Sie im neuen Verfahren an, bei 10.000 Euro also 5.000. Melden Sie rechtzeitig an, die Frist steht in der Insolvenzdatei; die alte Anmeldung gilt nicht weiter. -/
theorem frage_wieder_insolvent :
    SanierungsplanNichtigkeit.zurueckgeben false .nein .ja = .ausgeschlossen ∧ SanierungsplanVerzug.restNachVerzugCent 1000000 200 100000 = 500000 ∧ SanierungsplanVerzug.restNachVerzugCent 1000000 200 200000 = 0 := by
  decide

/-- **Frage:** Ich habe mein ganzes Vermögen einem Treuhänder übergeben, damit er es für die Gläubiger verkauft. Was ist, wenn der Erlös nicht für die Quote reicht?
    **Antwort:** Ihre alten Schulden leben nicht wieder auf, wenn Sie alles rechtzeitig übergeben haben (§ 157m Insolvenzordnung). Den Teil der versprochenen Quote, der fehlt, schulden Sie aber weiter. Haben Sie etwas zurückbehalten, ist dieser Schutz unsicher. Der Treuhänder hat zwei Jahre Zeit, das Gericht kann bis zu drei Jahre dazugeben (§ 157i); ob es noch länger geht, ist umstritten. -/
theorem frage_treuhaender_reicht_nicht :
    SanierungsplanVermoegen.verzugsfolgen .alles true .ja = .nein ∧ SanierungsplanVermoegen.verzugsfolgen .wesentliches true .ja = .offen ∧ SanierungsplanVermoegen.restCent 1000000 300 150000 false = 150000 ∧ SanierungsplanVermoegen.erstrecken .wortlaut ⟨2020, 10, 27⟩ 0 36 (some ⟨2022, 10, 1⟩) .ja .ja = .besteht ∧
    SanierungsplanVermoegen.erstrecken .wortlaut ⟨2020, 10, 27⟩ 36 24 (some ⟨2025, 10, 24⟩) .ja .ja = .ausgeschlossen ∧ SanierungsplanVermoegen.erstrecken .reduktion ⟨2020, 10, 27⟩ 36 24 (some ⟨2025, 10, 24⟩) .ja .ja = .besteht := by
  decide +kernel

/-- **Frage:** Ich habe Eigenverwaltung. Darf der Sanierungsverwalter meine Firma ohne mich verkaufen?
    **Antwort:** Nein, dafür braucht er Ihre Zustimmung (§ 172 Insolvenzordnung). Den Verkauf schließt er ab, nicht Sie, und meist müssen auch Gläubigerausschuss und Gericht zustimmen (§ 117). Dieser Schutz endet, wenn Ihnen die Eigenverwaltung entzogen wird. Auch dann darf in den ersten 90 Tagen des Sanierungsverfahrens ohne Ihre Zustimmung nicht verkauft werden (§ 168). -/
theorem frage_verkauf_ohne_mich :
    Sanierungsverwalter.verwalterDarf .abschluss117 false false = .ausgeschlossen ∧ Sanierungsverwalter.verwalterDarf .abschluss117 false true = .besteht ∧ Sanierungsverwalter.zustaendig .abschluss117 = .verwalter ∧ Sanierungsverfahren.verwertungErlaubt ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩ none false = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.Fragen.InsolvenzEigenverwaltung
