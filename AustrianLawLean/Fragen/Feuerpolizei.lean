import AustrianLawLean.NOeFwG.Brandverhuetung
import AustrianLawLean.NOeFwG.Feuerbeschau
import AustrianLawLean.NOeFwG.Rauchfang
import AustrianLawLean.NOeFwG.Brandfall
import AustrianLawLean.NOeFwG.Strafen
import AustrianLawLean.VbgFwG.Reinigung
import AustrianLawLean.VbgFwG.Strafen

/-!
# Fragen: Rauchfangkehrer, Feuerbeschau und Brandschutz in Niederösterreich und Vorarlberg

Beispielfragen an die Module zum NÖ Feuerwehrgesetz 2015 (§§ 7 bis 31, 85) und zur Vorarlberger Feuerpolizeiordnung
(§§ 2 bis 6, 13, 29, 58). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Feuerpolizei

/-! ## Niederösterreich: Feuerbeschau und Rauchfangkehrer -/

open NOeFwG.Feuerbeschau in
/-- **Frage:** Der Rauchfangkehrer in Niederösterreich hat mir die Feuerbeschau nur eine Woche vorher angesagt. Muss ich ihn
    dafür ins Haus lassen?
    **Antwort:** Nein, im Modell nicht. Er muss spätestens zwei Monate vorher verständigen (§ 15 Abs 1 NÖ FG 2015), und das
    Landesverwaltungsgericht Niederösterreich hat eine Strafe in so einem Fall aufgehoben. Angenommen ist eine gewöhnliche
    Beschau (alle zehn Jahre), nicht eine wegen eines Verdachts auf Mängel, dass kein Bescheid zur Duldung vorliegt und dass ich mit der kurzen Frist nicht einverstanden war. -/
theorem beschau_eine_woche_vorher :
    verstaendigungRechtzeitig ⟨2026, 5, 3⟩ ⟨2026, 5, 11⟩ = some .nein ∧
    zutrittZuGestatten ⟨2026, 5, 11⟩ .regelmaessig false false false = some .nein := by decide +kernel

open NOeFwG.Strafen in
/-- **Frage:** Mein Heizkessel in Niederösterreich steht seit zwei Jahren still, weil ich auf Wärmepumpe umgestellt habe. Ich habe das dem
    Rauchfangkehrer nie schriftlich gemeldet und ihn nicht kehren lassen. Bin ich deshalb strafbar?
    **Antwort:** Nein, nicht wegen der unterlassenen Kehrung: Länger als ein Jahr unbenützte Anlagen sind nicht
    überprüfungspflichtig (§ 18 Abs 2 NÖ FG 2015; so auch das Landesverwaltungsgericht Niederösterreich). Gemeint sind Termine
    nach Ablauf des ersten Jahres Stillstand; frühere waren noch Pflicht. Die schriftliche
    Meldung verlangt das Gesetz trotzdem, und vor dem nächsten Einheizen muss der Rauchfangkehrer prüfen. -/
theorem stillgelegter_kessel :
    verwirklicht ⟨2026, 11, 2⟩ (.kehren true false false) = some false ∧
    NOeFwG.Rauchfang.pruefungVorWiederbenuetzungErfuellt ⟨2026, 11, 2⟩ true false = some false := by decide +kernel

open NOeFwG.Rauchfang in
/-- **Frage:** Darf ich in Niederösterreich die lösbaren Verbindungsstücke an meinem raumluftabhängigen Ofen selbst kehren, ohne den
    Rauchfangkehrer zu holen?
    **Antwort:** Ja, das Kehren dieser Teile geht ohne ihn (§ 17 Abs 2 NÖ FG 2015). Die Überprüfung macht weiterhin der
    Rauchfangkehrer. -/
theorem selbst_kehren :
    rauchfangkehrerNoetig ⟨2026, 1, 1⟩ .kehren true = some false ∧
    rauchfangkehrerNoetig ⟨2026, 1, 1⟩ .ueberpruefen true = some true := by decide +kernel

/-! ## Niederösterreich: Verbrennen, Lagern, Brandfall -/

open NOeFwG.Brandfall in
/-- **Frage:** Bei einem Brand in der Nachbarschaft in Niederösterreich steht mein Auto so, dass die Feuerwehr nicht vorbeikommt. Ich habe nichts
    verständigt, weil das schon jemand getan hat. Habe ich trotzdem eine Pflicht verletzt?
    **Antwort:** Ja, wenn Sie es wegfahren könnten und es stehen lassen: Wer die Brandbekämpfung durch Gegenstände
    behindert, verletzt § 26 Z 2 NÖ FG 2015, ohne dass es auf Zumutbarkeit ankommt. Ob das auch gilt, wenn Sie vom Brand
    nichts wissen oder nicht wegfahren können, ist nicht geprüft. -/
theorem auto_im_weg :
    brandfallPflichtVerletzt ⟨2026, 1, 1⟩ ⟨.nein, false, true, true, true, true, true, .ja⟩ = some .ja := by decide +kernel

open NOeFwG.Brandfall in
/-- **Frage:** Kann die Gemeinde in Niederösterreich dem Eigentümer eines dreigeschossigen Wohnhauses Feuerlöscher mit Bescheid vorschreiben,
    weil die Zufahrt für die Feuerwehr schwierig ist?
    **Antwort:** Nein, nicht nach § 24 Abs 1 NÖ FG 2015: Wohngebäude bis zu vier oberirdischen Geschoßen sind ausgenommen. Andere
    Vorschriften (etwa die Bauordnung) sind nicht geprüft. -/
theorem feuerloescher_wohnhaus :
    geraetePflicht ⟨2026, 1, 1⟩ ⟨.ja, .nein, .wohnen, 3, false⟩ = some .nein := by decide +kernel

/-! ## Vorarlberg: Reinigung der Feuerungsanlagen -/

open VbgFwG.Reinigung in
/-- **Frage:** Ich heize in Vorarlberg das ganze Jahr mit Heizöl extra leicht. Reicht es, den Rauchfangkehrer einmal im Jahr
    zu holen?
    **Antwort:** Nein. Bei ganzjährigem Betrieb ist mindestens alle sechs Monate zu reinigen (§ 2 Abs 2 Feuerpolizeiordnung);
    die Gemeinde kann noch kürzere Fristen festsetzen (§ 2 Abs 5). -/
theorem heizoel_ganzjaehrig :
    hoechstabstand ⟨2026, 1, 1⟩ .heizoelLeicht true none none = some 6 := by decide +kernel

open VbgFwG.Reinigung in
/-- **Frage:** Darf in Vorarlberg der Installateur meine Gasheizung reinigen, statt des Rauchfangkehrers?
    **Antwort:** Ja, aber nur die Gasfeuerstätte selbst, wenn die Reinigung von seiner Gewerbeberechtigung umfasst ist (§ 3 Abs 1
    Feuerpolizeiordnung). Abgasfang und Verbindungsstücke gehören auch zur Feuerungsanlage und bleiben beim Rauchfangkehrer. -/
theorem installateur_gas :
    darfReinigen ⟨2026, 1, 1⟩ .andererGewerbetreibender true true = some true ∧
    darfReinigen ⟨2026, 1, 1⟩ .andererGewerbetreibender false true = some false := by decide +kernel

open VbgFwG.Reinigung in
/-- **Frage:** Darf in Vorarlberg ein schliefbarer Rauchfang (in den man hineinkriechen kann) ausgebrannt werden, wenn es
    nötig ist, der Zustand es erlaubt und es weder windig noch anhaltend trocken ist?
    **Antwort:** Offen. Das Gesetz sagt, schliefbare Rauchfänge „sollen nicht“ ausgebrannt werden (§ 4 Abs 4
    Feuerpolizeiordnung); ob das ein Verbot ist, lässt das Modell offen. -/
theorem schliefbarer_rauchfang :
    ausbrennenZulaessig ⟨2026, 1, 1⟩ true true false false true = some .offen := by decide +kernel

open VbgFwG.Strafen in
/-- **Frage:** Ich habe in Vorarlberg im Garten ein stark rauchendes Feuer gemacht, ohne die Feuerwehr zu informieren. Die
    Feuerwehr ist aber nicht ausgerückt. Ist das eine Übertretung nach der Feuerpolizeiordnung wegen der Rauchentwicklung?
    **Antwort:** Nein, wenn Sie einen Feuerwehreinsatz weder auslösen wollten noch in Kauf genommen haben: § 58 Abs 1 lit e verlangt, dass unnötig
    Feuerwehrmaßnahmen ausgelöst werden. Wer einen Einsatz vorsätzlich auslösen will oder das in Kauf nimmt, kann schon für
    den Versuch bestraft werden (§ 58 Abs 3). Andere Verbote (§ 58 Abs 1 lit a mit § 1, Luftreinhalterecht) sind nicht
    geprüft. -/
theorem rauch_ohne_einsatz :
    verwirklicht ⟨2026, 6, 1⟩ (.rauch true true true false) = some false := by decide +kernel

end AustrianLawLean.Fragen.Feuerpolizei
