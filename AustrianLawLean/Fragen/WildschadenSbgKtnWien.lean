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
/-- **Frage:** Ich habe in Salzburg am Montag, 1. Juni 2026, Verbiss auf meiner Wiese bemerkt und melde ihn dem Jagdinhaber mit
    Ort, Art und Ausmaß erst am Dienstag, 9. Juni. Ist mein Anspruch sicher weg?
    **Antwort:** Offen: Die Woche endete am 8. Juni, der Anspruch erlischt aber nicht, wenn mich nachweisbar ein unvorhergesehenes
    oder unabwendbares Ereignis ohne mein Verschulden gehindert hat (§ 94 Abs 2 und 4). Ohne solches Ereignis: ja. Das gilt, wenn nichts anderes vereinbart ist. -/
theorem frage_sbg_woche :
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = .offen ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true .nein = .nein := by
  decide +kernel

open SbgJagdG.Wildschaden in
/-- **Frage:** Ein Raubtier, das das Salzburger Jagdgesetz als Beutegreifer behandelt, hat im Juni 2026 mein Weidegras
    zertrampelt. Zahlt der Jagdinhaber nach § 91 Abs 1?
    **Antwort:** Nein, Schäden durch Beutegreifer sind vom Wildschaden ausgenommen (§ 91 Abs 1 lit b). -/
theorem frage_sbg_beutegreifer :
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .beutegreifer } = some .nein := by
  decide

/-! ## Kärnten -/

open KtnJG.Wildschaden in
/-- **Frage:** In Kärnten hat ein Wolf im Juni 2026 eines meiner Schafe gerissen. Haftet die jagdausübungsberechtigte Person
    nach dem Jagdgesetz?
    **Antwort:** Nein, Wolf, Bär, Luchs, Biber und Fischotter sind ausgenommen (§ 74 Abs 4 Z 1). -/
theorem frage_ktn_wolf :
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .baerLuchsWolfBiberOtter, gegenstand := .tier } = some .nein := by
  decide

open KtnJG.Wildschaden in
/-- **Frage:** Meine Baumschule in Kärnten ist von einem 1,20 m hohen Zaun umgeben, den ich 2004 errichtet habe. Ich habe alle
    üblichen Vorkehrungen getroffen. Bekomme ich Ersatz für Verbiss im Juni 2026?
    **Antwort:** Ja: Für Einfriedungen von vor 2005 genügen 1,20 m (Anlage 1 Art VI Abs 14); ein neuer Zaun müsste 1,50 m hoch
    sein. Voraussetzung: Die Jagd ruht dort nicht, und Sie zeigen den Schaden binnen 14 Tagen an (§ 76). -/
theorem frage_ktn_zaun :
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 120 true) = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 120 false) = some .nein := by
  decide

/-! ## Wien -/

open WrJagdG.Wildschaden in
/-- **Frage:** Ein Tier, das nicht in der Liste des § 97 Abs 1 Wiener Jagdgesetz steht, hat im Juni 2026 meinen Acker
    beschädigt. Ist das ein ersatzfähiger Wildschaden?
    **Antwort:** Nein, ersetzt wird nur Schaden durch die dort genannten Arten (vorbehaltlich einer Verordnung nach Abs 2). -/
theorem frage_wien_art :
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .wild .andere } = some .nein := by
  decide

open WrJagdG.Wildschaden in
/-- **Frage:** Hasen haben im Juni 2026 in Wien meinen Gemüsegarten mit einjährigen Pflanzen geschädigt, der von einem
    hasensicheren, 80 cm hohen Zaun umgeben ist; der Pächter hat keine Vorkehrungen getroffen, und das Grundstück gehört zu
    keiner Eigenjagd. Muss Ersatz geleistet werden?
    **Antwort:** Ja, der Zaun gilt nach § 99 Abs 2 als Vorkehrung. Ein 79 cm hoher Zaun allein genügt nicht. Voraussetzung: Die Jagd
    ruht dort nicht (in einem Hausgarten beim Haus ruht sie, § 9 Abs 1) und der Schaden wird rechtzeitig angemeldet. -/
theorem frage_wien_garten :
    ersatz ⟨2026, 6, 1⟩ { musterGarten .einjaehrig 80 with verursacher := .wild .feldhase } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterGarten .einjaehrig 79 with verursacher := .wild .feldhase } = some .nein := by
  decide

end AustrianLawLean.Fragen.WildschadenSbgKtnWien
