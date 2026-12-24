import AustrianLawLean.IO.AuskunftSchuldner
import AustrianLawLean.IO.AusschussBeschluesse
import AustrianLawLean.IO.Forderungsanmeldung
import AustrianLawLean.IO.Forderungspruefung
import AustrianLawLean.IO.Glaeubigerversammlung
import AustrianLawLean.IO.Inventar
import AustrianLawLean.IO.Pruefungsprozess

/-!
# Fragen: Forderung anmelden, Prüfung und Gläubigerversammlung

Beispielfragen zu §§ 89 bis 113a IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzForderungAnmelden

open _root_.AustrianLawLean.IO

/-- **Frage:** Eine Firma, die mir 8.000 Euro schuldet, ist im Konkurs. Die Frist für die Anmeldung war der 1. April 2027, das habe ich übersehen. Ist mein Geld verloren?
    **Antwort:** Nein. Melden Sie die Forderung sofort beim Insolvenzgericht an, auch weil erst die Anmeldung ihre Verjährung aufhält (§ 9). Eine verspätete Anmeldung zählt noch, solange sie spätestens 14 Tage vor der Tagsatzung über die Schlussrechnung beim Gericht einlangt (§ 107 Insolvenzordnung). Ist diese Tagsatzung etwa am 20. Oktober, geht es bis 6. Oktober. Was bis zu Ihrer Anmeldung schon verteilt wurde, müssen Sie bei der nächsten Verteilung ausdrücklich nachverlangen.
    Für die Verspätung zahlen Sie dem Insolvenzverwalter in der Regel 50 Euro plus Umsatzsteuer. Das entfällt, wenn Sie nicht früher anmelden konnten, zum Beispiel weil Unterlagen beim Verwalter lagen. Schreiben Sie diesen Grund schon in die Anmeldung und legen Sie Belege bei. Vergessen oder Übersehen ist kein solcher Grund. -/
theorem frage_anmeldefrist_versaeumt :
    let v : Forderungsanmeldung.Verfahrensstand := ⟨⟨2027, 4, 1⟩, some ⟨2027, 10, 20⟩, none⟩
    Forderungsanmeldung.behandlung v ⟨2027, 6, 1⟩ false = .besonderePruefung ∧ Forderungsanmeldung.behandlung v ⟨2027, 10, 6⟩ false = .besonderePruefung ∧ Forderungsanmeldung.behandlung v ⟨2027, 10, 7⟩ false = .nichtBeachten ∧
    Forderungsanmeldung.kostenersatz .besonderePruefung .nein true true = .besteht ∧ Forderungsanmeldung.kostenersatz .besonderePruefung .ja true true = .ausgeschlossen ∧ Forderungsanmeldung.kostenersatz .besonderePruefung .ja false true = .besteht ∧ Forderungsanmeldung.ersatzNettoCent = 5000 := by
  decide

/-- **Frage:** Der Insolvenzverwalter hat meine Rechnung über 5.000 Euro bestritten. Was kann ich tun?
    **Antwort:** Sie können beim Insolvenzgericht auf Feststellung klagen, und zwar gegen den Verwalter und gegen Gläubiger, die wirksam bestritten haben (§§ 110, 111 Insolvenzordnung). Hat auch der Schuldner bestritten, klagen Sie ihn in der Regel nicht mit, nur dann, wenn er sein Vermögen ohne Verwalter selbst verwaltet. Das Gericht setzt dafür eine Frist von mindestens einem Monat. Fragen Sie vorher beim Verwalter nach, ob nur Belege fehlen: Er kann die Forderung auch später noch anerkennen.
    Sie können höchstens den angemeldeten Betrag einklagen und nur aus dem Grund, der in der Anmeldung steht. War die Anmeldung zu ungenau, können Sie das im Prozess nicht nachholen; melden Sie dann lieber neu an. Versäumen Sie die Frist, riskieren Sie, bei der Verteilung nichts zu bekommen; die Forderung selbst bleibt bestehen. Wer verliert, trägt die Prozesskosten. Holen Sie daher vorher Rat bei einer Anwältin oder einem Anwalt. Die Kosten der Anmeldung ersetzt Ihnen niemand. -/
theorem frage_forderung_bestritten :
    Pruefungsprozess.klaeger .richtigkeit none ⟨2027, 5, 10⟩ = .anmelder ∧ Pruefungsprozess.zustaendig .streitig .richtigkeit = .insolvenzgericht ∧ Pruefungsprozess.beklagte .richtigkeit [.verwalter, .glaeubiger true false false, .glaeubiger false false false, .schuldner false] = ([.verwalter, .glaeubiger true false false], []) ∧ Pruefungsprozess.fristLangGenug ⟨2027, 5, 10⟩ ⟨2027, 6, 9⟩ = false ∧
    Pruefungsprozess.begehrenZulaessig .rechtzeitig 500000 500000 = .besteht ∧ Pruefungsprozess.begehrenZulaessig .rechtzeitig 500000 600000 = .ausgeschlossen ∧ Pruefungsprozess.begehrenZulaessig .schluessigImProzess 500000 500000 = .ausgeschlossen ∧ Pruefungsprozess.beiVerteilung ⟨2027, 6, 10⟩ none ⟨2027, 9, 1⟩ = .nichtBeruecksichtigt ∧ Pruefungsprozess.ersatz (.prozess true) = .masse ∧ Pruefungsprozess.ersatz .anmeldung = .keiner := by
  decide

/-- **Frage:** Ich habe seit 2026 ein rechtskräftiges Urteil gegen meinen Kunden. Jetzt ist er insolvent. Muss ich die Forderung trotzdem anmelden?
    **Antwort:** Ja. Ohne Anmeldung bekommen Sie aus dem Verfahren nichts (§ 102 Insolvenzordnung). Nennen Sie in der Anmeldung unbedingt das Urteil mit Gericht und Aktenzahl.
    Das Urteil hilft Ihnen aber: Bestreitet jemand die Forderung, muss nicht mehr Klage erheben, wer das Urteil hat, sondern wer bestreitet (§ 110 Abs 2). Klagt er nicht innerhalb der Frist, die das Gericht setzt, gilt Ihre Forderung bei der Verteilung als nicht bestritten (§ 131 Abs 4). Geht es nur um den Rang der Forderung, ist nicht geklärt, wer klagen muss; dann sollten Sie vorsichtshalber selbst fristgerecht klagen. -/
theorem frage_urteil_und_insolvenz :
    Forderungsanmeldung.anzumelden .insolvenzforderung = .besteht ∧ Pruefungsprozess.klaeger .richtigkeit (some ⟨2026, 5, 1⟩) ⟨2027, 5, 10⟩ = .bestreitender ∧ Pruefungsprozess.verteilungMitTitel ⟨2027, 6, 10⟩ none ⟨2027, 9, 1⟩ = .wieUnbestritten ∧ Pruefungsprozess.klaeger .nurRang (some ⟨2026, 5, 1⟩) ⟨2027, 5, 10⟩ = .offen ∧ Pruefungsprozess.klaeger .richtigkeit none ⟨2027, 5, 10⟩ = .anmelder := by
  decide

/-- **Frage:** Mein Arbeitgeber ist insolvent und schuldet mir zwei Monatslöhne. Genügt es, Insolvenz-Entgelt zu beantragen?
    **Antwort:** Nein. Sie müssen den offenen Lohn auch beim Insolvenzgericht anmelden, sonst bekommen Sie in der Regel kein Insolvenz-Entgelt (§ 1 Abs 5 IESG). Sie können den Antrag auf Insolvenz-Entgelt gleich der Anmeldung beilegen; das Gericht leitet ihn an die IEF-Service GmbH weiter (§ 104 Insolvenzordnung). Dafür haben Sie sechs Monate ab der Eröffnung Zeit; endet Ihr Arbeitsverhältnis erst später, beginnen die sechs Monate mit dem Ende neu (§ 6 IESG).
    Bestreitet der Verwalter den Lohn, klagen Sie beim Arbeits- und Sozialgericht, nicht beim Insolvenzgericht. Lohn für die Zeit nach der Eröffnung ist in der Regel eine Masseforderung; die melden Sie nicht an, sondern verlangen sie vom Verwalter. Arbeiterkammer und Gewerkschaft helfen beim Ausfüllen. -/
theorem frage_lohn_anmelden :
    Forderungsanmeldung.anzumelden .insolvenzforderung = .besteht ∧ Forderungsanmeldung.anzumelden .masseforderung = .ausgeschlossen ∧ Pruefungsprozess.zustaendig .arbeit .richtigkeit = .arbeitsgericht ∧ Forderungsanmeldung.ausfertigungen .papier = 2 := by
  decide

/-- **Frage:** Ich bin im Privatkonkurs und habe die Verwaltung meines Vermögens selbst. Ein Inkassobüro hat 3.000 Euro angemeldet, die ich nicht schulde. Muss ich etwas tun?
    **Antwort:** Ja. Gehen Sie zur Prüfungstagsatzung und bestreiten Sie die Forderung ausdrücklich (§ 105 Insolvenzordnung). Gibt es keinen Verwalter, zählt Ihre Erklärung an seiner Stelle, und die Forderung ist nicht festgestellt. Das Inkassobüro muss dann klagen, außer es hat schon einen Zahlungsbefehl oder ein Urteil; in diesem Fall müssen Sie klagen, und zwar innerhalb der Frist, die das Gericht setzt.
    Erkennen Sie die Forderung an, gilt sie als festgestellt. Sie bindet Sie dann auch nach dem Verfahren, und die Eintragung wirkt wie ein Urteil (§§ 60, 61). Die staatlich anerkannte Schuldenberatung bereitet Sie kostenlos auf den Termin vor. -/
theorem frage_schuldner_bestreitet_inkasso :
    Forderungspruefung.kannBestreiten (.schuldner true) .richtigkeit = .besteht ∧ Forderungspruefung.festgestellt .bestritten [] = some false ∧ Pruefungsprozess.klaeger .richtigkeit none ⟨2027, 5, 10⟩ = .anmelder ∧ Pruefungsprozess.klaeger .richtigkeit (some ⟨2025, 2, 1⟩) ⟨2027, 5, 10⟩ = .bestreitender ∧ Pruefungsprozess.beklagte .richtigkeit [.schuldner true] = ([.schuldner true], []) ∧
    Forderungspruefung.nachDemVerfahren .zahlungsplan .anerkannt [] = some (.besteht, .exekution .nurNachPlan) := by
  decide

/-- **Frage:** Ich habe meinem Sohn vor einem Jahr mein Auto geschenkt. Muss ich das im Konkurs angeben?
    **Antwort:** Ja. Ins Vermögensverzeichnis gehört alles, was Sie nahen Angehörigen in den letzten zwei Jahren vor dem Antrag überlassen haben (§ 100a Insolvenzordnung). Nicht anführen müssen Sie übliche Gelegenheitsgeschenke, Leistungen, zu denen Sie gesetzlich verpflichtet waren (etwa Unterhalt), und angemessene Zuwendungen aus Anstand, aus sittlicher Pflicht oder für gemeinnützige Zwecke. Im Zweifel führen Sie die Schenkung an. Sagen Sie es dem Verwalter auch, wenn er nicht danach fragt.
    Der Verwalter kann die Schenkung unter Umständen anfechten und das Auto zurückverlangen. Verschweigen ist riskant: Wer Auskünfte beharrlich und ohne Grund verweigert oder das Verzeichnis nicht vorlegt, kann in Haft genommen werden (§ 101), und falsche Angaben können strafbar sein. Unterlagen, die andere haben, müssen Sie nicht selbst besorgen. -/
theorem frage_auto_verschenkt :
    AuskunftSchuldner.verfuegungAnzugeben ⟨2027, 3, 20⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ true false = some .besteht ∧ AuskunftSchuldner.verfuegungAnzugeben ⟨2027, 3, 20⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ true true = some .nichtGeregelt ∧ AuskunftSchuldner.pflicht (.auskunft .ja) = .besteht ∧ AuskunftSchuldner.pflicht .unterlagenDritter = .ausgeschlossen ∧
    AuskunftSchuldner.haft ⟨.ja, .ja, .nein, .nein, .nein⟩ = .besteht ∧ AuskunftSchuldner.haft ⟨.nein, .nein, .nein, .ja, .nein⟩ = .besteht := by
  decide

/-- **Frage:** Ich habe einem Bekannten 10.000 Euro geliehen. Zur Sicherheit hat er mir einen Teil seines Lohns abgetreten. Jetzt ist er im Privatkonkurs. Bleibt mir der Lohn?
    **Antwort:** Nur, wenn Sie sich rechtzeitig melden, und auch dann nur für begrenzte Zeit. Sie müssen dem Insolvenzgericht die Abtretung bekannt geben, bevor über den Zahlungsplan abgestimmt wird, sonst erlischt sie (§ 113a Insolvenzordnung). Melden Sie zugleich die 10.000 Euro als Forderung an und geben Sie an, wie viel davon der Lohn voraussichtlich deckt (§ 103 Abs 3).
    Auch eine rechtzeitig gemeldete Abtretung endet etwa zwei Jahre nach der Eröffnung (§ 12a). Sie gilt außerdem nur für den Teil des Lohns, der gepfändet werden darf. -/
theorem frage_lohn_abgetreten :
    let l := Forderungsanmeldung.lohnrechtNach113aErloschen ⟨2027, 3, 1⟩
    Forderungsanmeldung.anzumelden (.absonderung true) = .besteht ∧ l (some ⟨2027, 5, 31⟩) (some ⟨2027, 6, 15⟩) = some .nein ∧ l (some ⟨2027, 6, 16⟩) (some ⟨2027, 6, 15⟩) = some .ja ∧ l none (some ⟨2027, 6, 15⟩) = some .ja ∧
    Forderungsanmeldung.fehlend ⟨2027, 3, 1⟩ false true [.betrag, .tatsachen, .rang, .beweismittel, .eigentumsvorbehalt, .aufrechnung] = some [.pfandUndDeckung] := by
  decide

/-- **Frage:** Wir sind zwei Lieferanten und haben zusammen 30 Prozent aller Forderungen gegen eine insolvente Firma. Können wir eine Gläubigerversammlung verlangen und dort etwas durchsetzen?
    **Antwort:** Ja, verlangen können Sie sie. Dafür braucht es mindestens zwei Gläubiger mit zusammen einem Viertel der Forderungen; schreiben Sie dem Gericht, worüber verhandelt werden soll (§ 91 Insolvenzordnung). Beschlossen wird nur, was vorher angekündigt war.
    Durchsetzen können Sie sich, wenn Ihre Forderungen mehr als die Hälfte der Beträge ausmachen, die in der Versammlung vertreten sind. Wer nicht kommt, zählt nicht mit (§ 92). Mit 30 Prozent gewinnen Sie also, wenn die anderen Anwesenden zusammen weniger haben. Das Gericht kann den Beschluss binnen acht Tagen aufheben, wenn er den gemeinsamen Interessen der Gläubiger schadet (§ 95). -/
theorem frage_versammlung_verlangen :
    Glaeubigerversammlung.einzuberufen false false [20000000, 10000000] 100000000 true = .besteht ∧ Glaeubigerversammlung.einzuberufen false false [30000000] 100000000 true = .nichtGeregelt ∧ Glaeubigerversammlung.beschlussfaehigUeber .keine false = .ausgeschlossen ∧
    Glaeubigerversammlung.angenommen ⟨2027, 6, 1⟩ 30000000 25000000 0 = some .ja ∧ Glaeubigerversammlung.angenommen ⟨2027, 6, 1⟩ 30000000 40000000 0 = some .nein ∧ AusschussBeschluesse.aufheben ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ .ja .nein = some .besteht := by
  decide +kernel

/-- **Frage:** In meiner Halle steht noch eine Maschine einer Firma, die gerade in Konkurs gegangen ist. Muss ich mich melden?
    **Antwort:** Ja. Sobald Sie vom Konkurs wissen, müssen Sie dem Insolvenzverwalter sagen, dass die Maschine bei Ihnen steht, und ihn die Maschine besichtigen und schätzen lassen (§ 97 Insolvenzordnung). Melden Sie sich nicht oder zu spät und entsteht dadurch ein Schaden, haften Sie dafür, wenn Sie daran schuld sind.
    Haben Sie selbst ein Recht an der Maschine, etwa weil Sie sie gekauft und bezahlt haben, sagen Sie das gleich dazu: Der Verwalter muss Ihren Anspruch im Inventar vermerken. Dass die Maschine im Inventar steht, heißt noch nicht, dass sie der Firma gehört. -/
theorem frage_maschine_in_der_halle :
    Inventar.anzeigepflicht .ja .ja = .besteht ∧ Inventar.anzeigepflicht .ja .nein = .nichtGeregelt ∧ Inventar.haftung .besteht .nein .ja .ja = .besteht ∧ Inventar.haftung .besteht .nein .ja .nein = .nichtGeregelt ∧ Inventar.haftung .besteht .ja .ja .ja = .nichtGeregelt ∧ Inventar.eintrag .offen true = .mitVermerk := by
  decide

end AustrianLawLean.Fragen.InsolvenzForderungAnmelden
