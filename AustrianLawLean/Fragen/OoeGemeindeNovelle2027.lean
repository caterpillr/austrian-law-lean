import AustrianLawLean.OoeGO.Novelle2027
import AustrianLawLean.OoeGO.Novelle2027Verfahren

/-!
# Fragen: Oberösterreichische Gemeinden ab 2027

Beispielfragen an die Module `OoeGO.Novelle2027` und `OoeGO.Novelle2027Verfahren` (Oö. Gemeinderechts-Novelle 2026,
LGBl. Nr. 121/2026, in Kraft seit 1. Jänner 2027). Die Oö. Gemeindeordnung gilt nicht für Linz, Wels und Steyr.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeGemeindeNovelle2027

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeGO
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie verletzen 2027 in einer oberösterreichischen Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) eine
ortspolizeiliche Verordnung, die das zur Verwaltungsübertretung erklärt. Droht Ihnen noch Arrest als Strafe?
**Antwort:** Nein: Für Taten ab 2027 ist als Strafe nur Geld bis 1 000 Euro vorgesehen. Wird die Geldstrafe nicht bezahlt, kann aber
weiterhin eine Ersatzfreiheitsstrafe vollzogen werden (§ 41 Abs 1 Oö. GemO 1990). -/
theorem frage_arrest :
    Novelle2027.strafrahmen true ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ .offen = some ⟨some 1000, .nein⟩ := by decide +kernel

/-- **Frage:** Sie haben 2026 in einer oberösterreichischen Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) eine
ortspolizeiliche Verordnung verletzt, die das zur Verwaltungsübertretung erklärt. Eine Geldstrafe reicht aus, und Sie werden erst
2027 bestraft. Gilt schon die neue Höchststrafe von 1 000 Euro?
**Antwort:** Nein: Es bleibt bei höchstens 220 Euro (§ 41 Abs 1 Oö. GemO 1990, § 1 Abs 2 VStG). -/
theorem frage_ooegemeindenovelle2027_strafe_alt :
    Novelle2027.strafrahmen true ⟨2026, 12, 1⟩ ⟨2027, 2, 1⟩ .nein = some ⟨some 220, .nein⟩ := by decide +kernel

/-- **Frage:** Kann eine oberösterreichische Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) ab 2027 eine
Ehrenbürgerschaft mit zwei Dritteln der Stimmen verleihen?
**Antwort:** Ja: Zur Verleihung genügen zwei Drittel der anwesenden Mitglieder des Gemeinderats; zur Aberkennung braucht es weiter
drei Viertel (§ 16 Abs 1 und 4 Oö. GemO 1990). -/
theorem frage_ehrung : Novelle2027.ehrungsbeschluss .verleihung ⟨2027, 2, 1⟩ 20 30 = some .ja := by decide +kernel

/-- **Frage:** Eine oberösterreichische Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) erkennt 2027 eine Ehrung ab.
Muss die geehrte Person das Ehrenzeichen zurückgeben?
**Antwort:** Ja, die ausgezeichnete Person muss es zurückstellen; Erben trifft diese Pflicht nicht (§ 16 Abs 4 Oö. GemO 1990). -/
theorem frage_ehrenzeichen :
    Novelle2027.rueckgabepflicht true ⟨2027, 2, 1⟩ = some true ∧
    Novelle2027.rueckgabepflicht false ⟨2027, 2, 1⟩ = some false := by decide +kernel

/-- **Frage:** Muss die Bürgermeisterin einer oberösterreichischen Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) ab 2027
die Anfrage eines Gemeinderatsmitglieds binnen zwei Monaten beantworten?
**Antwort:** Ja, bei Angelegenheiten des eigenen Wirkungsbereichs: mündlich in einer Gemeinderatssitzung oder schriftlich; wird die Antwort verweigert, ist das in derselben Zeit zu
begründen (§ 63a Abs 3 Oö. GemO 1990). -/
theorem frage_ooegemeindenovelle2027_anfrage :
    Novelle2027Verfahren.anfrageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = some .ja ∧
    Novelle2027Verfahren.anfrageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf der Gemeindevorstand einer oberösterreichischen Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) ab
2027 im Umlaufweg beschließen, wenn ein Mitglied gegen diesen Weg ist?
**Antwort:** Nein: Ein einziger Widerspruch gegen den Umlaufweg genügt (§ 57 Abs 3c Oö. GemO 1990). -/
theorem frage_ooegemeindenovelle2027_umlauf :
    Novelle2027Verfahren.umlaufBeschlossen
      { Novelle2027Verfahren.beispielUmlauf with widerspruchGegenUmlauf := true } = some .nein := by decide +kernel

/-- **Frage:** Eine oberösterreichische Gemeinde ohne eigenes Statut (nicht Linz, Wels oder Steyr) beginnt 2027 die öffentliche
Einsicht in den Entwurf des Rechnungsabschlusses. Ist eine Woche lang genug?
**Antwort:** Ja: Seit 2027 muss der Entwurf zumindest eine Woche während der Amtsstunden einzusehen sein, vorher waren es zwei.
Einwendungen gegen den Entwurf sind nur innerhalb dieser Frist möglich (§ 92 Abs 9 Oö. GemO 1990). -/
theorem frage_auflage : Novelle2027.auflageRechnungsabschluss ⟨2027, 3, 1⟩ 7 = some true := by decide +kernel

end AustrianLawLean.Fragen.OoeGemeindeNovelle2027
