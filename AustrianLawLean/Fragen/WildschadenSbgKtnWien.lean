import AustrianLawLean.SbgJagdG.Wildschaden
import AustrianLawLean.KtnJG.Wildschaden
import AustrianLawLean.WrJagdG.Wildschaden

/-!
# Fragen: Wildschaden in Salzburg, Kärnten und Wien

Beispielfragen an die Module `…Wildschaden`. Die Antworten gelten im Modell, für die genannten Daten und Annahmen (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WildschadenSbgKtnWien

/-! ## Salzburg -/

open SbgJagdG.Wildschaden in
/-- **Frage:** Sie haben in Salzburg am Montag, 1. Juni 2026, Verbiss auf Ihrer Wiese bemerkt. Sie melden ihn dem Jagdinhaber erst
    am Dienstag, 9. Juni, mit allen nötigen Angaben. Ist Ihr Anspruch sicher verloren?
    **Antwort:** Offen. Die Wochenfrist ist am 8. Juni abgelaufen, aber ein unvorhergesehenes oder unabwendbares Ereignis ohne Ihr
    Verschulden kann Sie entschuldigen. Ohne ein solches Ereignis ist der Anspruch verloren. -/
theorem frage_sbg_woche :
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true = some .ja ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .offen ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true .nein = some .nein := by
  decide +kernel

open SbgJagdG.Wildschaden in
/-- **Frage:** Ein Raubtier, das rechtlich als Beutegreifer gilt, hat im Juni 2026 in Salzburg Ihre Wiese beschädigt. Muss der
    Jagdinhaber den Schaden ersetzen?
    **Antwort:** Nein. Schäden durch Beutegreifer zählen in Salzburg nicht zum Wildschaden. Haben Sie mit dem Jagdinhaber etwas
    Besonderes vereinbart, richtet sich der Ersatz nach der Vereinbarung. -/
theorem frage_sbg_beutegreifer :
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .beutegreifer } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .beutegreifer, vereinbarung := true } = none := by
  decide

/-! ## Kärnten -/

open KtnJG.Wildschaden in
/-- **Frage:** Ein Wolf hat im Juni 2026 in Kärnten eines Ihrer Schafe gerissen. Müssen die Jagdberechtigten nach dem Jagdgesetz
    Ersatz leisten?
    **Antwort:** Nein. Schäden durch Wolf, Bär, Luchs, Biber und Fischotter sind ausgenommen. -/
theorem frage_ktn_wolf :
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .baerLuchsWolfBiberOtter, gegenstand := .tier } = some .nein := by
  decide

open KtnJG.Wildschaden in
/-- **Frage:** Rehwild hat im Juni 2026 Ihre Baumschule in Kärnten verbissen, die ein 2004 errichteter, 1,20 Meter hoher Zaun umgibt;
    die üblichen Vorkehrungen haben Sie getroffen. Bekommen Sie Ersatz?
    **Antwort:** Ja, denn bei Zäunen von vor 2005 genügen 1,20 Meter. Die Jagd darf dort nicht ruhen, und die Fläche darf zu keiner
    Eigenjagd gehören. Sie dürfen nichts anderes vereinbart und den Schaden nicht mitverursacht haben. Melden Sie ihn binnen 14 Tagen. -/
theorem frage_ktn_zaun :
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 120 true) = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 120 false) = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterBaumschule 120 true with jagdRuht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterBaumschule 120 true with eigenjagd := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterBaumschule 120 true with vereinbarung := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterBaumschule 120 true with mitverursacht := .ja } = some .offen ∧
    anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .nein := by
  decide +kernel

/-! ## Wien -/

open WrJagdG.Wildschaden in
/-- **Frage:** Ein Tier, dessen Art das Wiener Jagdgesetz beim Wildschaden nicht nennt, hat im Juni 2026 Ihren Acker in Wien
    beschädigt. Muss dafür nach dem Jagdgesetz Ersatz geleistet werden?
    **Antwort:** Nein, ersetzt wird nur Schaden durch die genannten Arten. Eine Verordnung, die weitere Arten ergänzt, wurde im
    Rechtsinformationssystem nicht gefunden (Suche vom 25. Dezember 2026). -/
theorem frage_wien_art :
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .wild .andere } = some .nein := by
  decide

open WrJagdG.Wildschaden in
/-- **Frage:** Feldhasen haben im Juni 2026 in Wien Ihren Gemüsegarten mit einjährigen Pflanzen geschädigt, den ein hasensicherer,
    80 Zentimeter hoher Zaun umgibt. Muss Ersatz geleistet werden?
    **Antwort:** Ja, denn ein solcher Zaun genügt als Schutz. Die Jagd darf dort nicht ruhen, und das Grundstück darf zu keiner
    Eigenjagd gehören. Sie müssen den Schaden anmelden, solange er noch beurteilt werden kann. -/
theorem frage_wien_garten :
    ersatz ⟨2026, 6, 1⟩ { musterGarten .einjaehrig 80 with verursacher := .wild .feldhase } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterGarten .einjaehrig 79 with verursacher := .wild .feldhase } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterGarten .einjaehrig 80 with verursacher := .wild .feldhase, jagdRuht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterGarten .einjaehrig 80 with verursacher := .wild .feldhase, eigenjagd := true } = none ∧
    gewahrt { musterAnmeldung with wahrnehmbar := .nein } .nein = .nein ∧ gewahrt musterAnmeldung .nein = .ja := by
  decide

end AustrianLawLean.Fragen.WildschadenSbgKtnWien
