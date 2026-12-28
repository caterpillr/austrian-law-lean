import AustrianLawLean.BgldStrG.Baulast
import AustrianLawLean.BgldStrG.Benuetzung
import AustrianLawLean.BgldStrG.Gueterweg
import AustrianLawLean.NOeStrG.Kosten
import AustrianLawLean.NOeStrG.Sondernutzung
import AustrianLawLean.SbgStrG.Benuetzung
import AustrianLawLean.SbgStrG.Genossenschaft
import AustrianLawLean.StmkStrG.Beitraege
import AustrianLawLean.StmkStrG.Kosten
import AustrianLawLean.StVO.Verkehrsfremd

/-!
# Fragen: Straßen in Burgenland, Niederösterreich, Salzburg und der Steiermark (Benützung und Kosten)

Beispielfragen an die Module zu den vier Straßengesetzen der Länder. Die Antworten gelten im Modell und für die angegebenen Tage (Stand der
Texte: 27. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassengesetzeRest

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Im Burgenland wird am 14. Juni 2026 gewählt. Brauchen Sie am 1. Mai 2026 für einen Ständer mit
    Wahlwerbung auf dem Gehsteig die Zustimmung der Straßenverwaltung?
    **Antwort:** Nein, von zehn Wochen vor bis zwei Wochen nach dem Wahltag verlangt das burgenländische Straßengesetz
    keine Zustimmung. Einfach aufstellen dürfen Sie den Ständer trotzdem nicht. Für Werbung auf der Straße braucht es nach
    § 82 StVO eine Bewilligung der Behörde. -/
theorem frage_bgld_wahlplakat :
    BgldStrG.Benuetzung.zustimmungsbedarf true .politischeWerbung (some ⟨2026, 6, 14⟩) ⟨2026, 5, 1⟩ = some .ausgenommen ∧
    StVO.Verkehrsfremd.bewilligungspflichtigNachRsp .keineVersammlung
      ⟨true, true, false, false, false, ⟨true, false, false⟩⟩ = true := by
  decide +kernel

/-- **Frage:** Sie bilden im Burgenland eine Interessentengemeinschaft für einen Güterweg und haben sie am 2. März
    2026 mit der Satzung der Gemeinde angezeigt. Die Gemeinde schweigt. Gilt die Gemeinschaft am 15. April 2026 als
    genehmigt?
    **Antwort:** Ja. Sie gilt als genehmigt, wenn die Gemeinde nicht binnen vier Wochen ab Einlangen untersagt. -/
theorem frage_bgld_gueterweg :
    BgldStrG.Gueterweg.genehmigt Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 15⟩ none none
      = some .ja := by
  decide +kernel

/-- **Frage:** Sie sind eine Gemeinde im Burgenland. Müssen Sie den Oberbau eines 2026 neu gebauten Gehsteigs an einer
    Landesstraße im Ortsgebiet bezahlen?
    **Antwort:** Ja. Den Unterbau zahlt das Land, den Oberbau ab der ungebundenen Tragschicht die Gemeinde. -/
theorem frage_bgld_gehsteig :
    BgldStrG.Baulast.ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2026, 2, 1⟩) false = some .gemeinde ∧
      BgldStrG.Baulast.ortsgebietBaukosten ⟨2026, 3, 1⟩ .unterbauNebenanlage false = some .land := by
  decide

/-- **Frage:** Sie wollen im Burgenland eine Zufahrt von Ihrem Grundstück an eine Landesstraße anlegen, und die
    Straßenverwaltung schweigt seit sieben Wochen auf Ihr Ansuchen. Dürfen Sie loslegen?
    **Antwort:** Nein. Schweigen ist keine Zustimmung. Sie können jetzt bei der Behörde eine Ausnahmebewilligung
    beantragen. -/
theorem frage_bgld_zufahrt :
    BgldStrG.Benuetzung.anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ none
      = some .antragAnBehoerde := by
  decide +kernel

/-- **Frage:** Sie stellen in Niederösterreich die Ausfahrt Ihres Hauses im Einvernehmen mit der Straßenverwaltung
    her, diese verzichtet aber nicht auf eine Vereinbarung. Geht es ohne schriftliche Vereinbarung?
    **Antwort:** Nein. Die Ausnahme braucht beides: die Herstellung im Einvernehmen und den Verzicht der
    Straßenverwaltung. -/
theorem frage_noe_ausfahrt :
    NOeStrG.Sondernutzung.vereinbarungsbedarfAm ⟨2026, 6, 1⟩ ⟨.ja, true, true, false⟩ = some .vereinbarungNoetig := by
  decide

/-- **Frage:** Ihr Betrieb in Niederösterreich fährt eine Zeit lang mit schweren Lastwagen über eine bestehende
    Straße, die Erhaltungskosten steigen aber nicht erheblich. Müssen Sie Mehrkosten zahlen?
    **Antwort:** Nein. Bei einer bestehenden Straße müssen die Erhaltungskosten erheblich steigen. -/
theorem frage_noe_lastwagen :
    NOeStrG.Kosten.unternehmenTraegtMehrkostenAm ⟨2026, 6, 1⟩ .ja (.bestehend .ja .nein) = some .nein := by
  decide

/-- **Frage:** Sie sind eine Gemeinde in der Steiermark und wollen von einem Linienbusunternehmen einen Beitrag zur
    Erhaltung Ihrer Gemeindestraße verlangen. Geht das?
    **Antwort:** Nein. Unternehmen mit linienmäßigem Autobusverkehr sind von der Beitragsleistung ausgenommen. -/
theorem frage_stmk_bus :
    StmkStrG.Beitraege.heranziehungAm ⟨2026, 6, 1⟩ { StmkStrG.Beitraege.beispiel with wer := .linienbus } = some .nicht := by
  decide

/-- **Frage:** Sie sind eine Gemeinde in der Steiermark und haben von einem Unternehmen eine Sicherheit für den
    Beitrag verlangt. Die Frist ist verstrichen, angedroht haben Sie nichts. Dürfen Sie jetzt den Fahrzeugverkehr
    untersagen?
    **Antwort:** Nein. Das geht erst nach vorheriger Androhung. -/
theorem frage_stmk_verbot :
    StmkStrG.Beitraege.verkehrsverbotZulaessigAm ⟨2026, 6, 1⟩ .ja false = some .nein := by
  decide

/-- **Frage:** Sie sind eine Gemeinde in der Steiermark und bringen am 31. März 2026 Einwendungen gegen den
    Kostenbeitrag für eine Ortsdurchfahrt ein. Der Betrag wurde am 2. März 2026 ermittelt. Ist das rechtzeitig?
    **Antwort:** Nein, wenn die vier Wochen am 2. März begonnen haben, denn sie enden dann am 30. März 2026. Ab wann die
    Frist läuft, sagt das Gesetz nicht. Wurde Ihnen der Betrag erst später mitgeteilt, kann die Frist später enden. -/
theorem frage_stmk_einwendung :
    StmkStrG.Kosten.einwendungRechtzeitig Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩
      = some .nein := by
  decide +kernel

/-- **Frage:** Ihre Zufahrt in Salzburg wird seit 25 Jahren von allen ungehindert benützt, weil es dringend nötig ist,
    und nicht bloß wegen Wegerechten. Dürfen Sie sie 2026 einfach für den öffentlichen Verkehr absperren?
    **Antwort:** Nein. Nach zwanzig Jahren darf der Verkehr nicht mehr ausgeschlossen werden, außer bei Bringungsanlagen.
    Diese Öffentlichkeit kann aber wieder verloren gehen, wenn die Benützung drei Jahre lang nachhaltig behindert wird und
    man das hinnimmt. Ein bloßer Wortwechsel genügt dafür nicht. -/
theorem frage_sbg_strassenzufahrt :
    SbgStrG.Benuetzung.ausschlussUnzulaessig ⟨2026, 9, 1⟩ false
      { SbgStrG.Benuetzung.beispiel with uebung := some (⟨2001, 9, 1⟩, ⟨2026, 9, 1⟩) } = some .ja := by
  decide +kernel

/-- **Frage:** In Salzburg stimmen drei von fünf Interessenten der Bildung einer Straßengenossenschaft zu, sie halten
    aber nur 40 Prozent der Beitragsanteile. Muss die Behörde sie bilden?
    **Antwort:** Nein. Die Zustimmenden müssen mehr als 50 Prozent der Beitragsanteile halten. Ob die Behörde von Amts
    wegen bilden kann, ist eine andere Frage. -/
theorem frage_sbg_genossenschaft :
    SbgStrG.Genossenschaft.bildungPflichtAm ⟨2026, 6, 1⟩ ⟨.ja, 5, 3, 400, 1000⟩ = some (some .nein) := by
  decide

/-- **Frage:** Sie und Ihre Schwester sind Miteigentümerinnen eines Grundstücks an einer Salzburger
    Interessentenstraße und stimmen verschieden ab; die Satzung sagt dazu nichts. Zählt das Grundstück als Zustimmung?
    **Antwort:** Nein. Verschiedene Stimmen der Miteigentümer zählen als Ablehnung. -/
theorem frage_sbg_miteigentum :
    SbgStrG.Genossenschaft.grundstuecksStimmeAm ⟨2026, 6, 1⟩ false [true, false] = some (some false) := by
  decide

end AustrianLawLean.Fragen.StrassengesetzeRest
