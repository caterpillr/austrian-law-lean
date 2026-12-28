import AustrianLawLean.VbgBergfG.Geltungsbereich
import AustrianLawLean.VbgBergfG.Ausflugsverkehr
import AustrianLawLean.VbgBergfG.Wanderfuehrer
import AustrianLawLean.VbgBergfG.Fuehrerpflichten
import AustrianLawLean.VbgBergfG.Strafen
import AustrianLawLean.VbgBergfG.SchulBetrieb
import AustrianLawLean.VbgBergfG.Anerkennung
import AustrianLawLean.VbgBergfG.Verband

/-!
# Fragen: Bergsteigen in Vorarlberg (Ausnahmen, Gastführer, Pflichten, Schulen, Verband)

Beispielfragen an die Module des Vorarlberger Bergführergesetzes. Die Annahmen der Antworten stehen in den
Dateiköpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BergsportVorarlbergRest

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.VbgBergfG.Geltungsbereich in
/-- **Frage:** Sie führen am 1. Juli 2026 in Vorarlberg gelegentlich Freunde auf eine Bergtour und verlangen dafür gar nichts. Fällt das unter das
    Vorarlberger Bergführergesetz?
    **Antwort:** Nein. In Vorarlberg ist das ausgenommen, wenn es wirklich nur gelegentlich im Freundeskreis geschieht (§ 1 Abs 2 lit a). -/
theorem frage_freunde_umsonst : ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 0 0) false = some .ja := by decide

open AustrianLawLean.VbgBergfG.Geltungsbereich in
/-- **Frage:** Und wenn Ihnen die Freunde in Vorarlberg nur die Fahrtkosten ersetzen?
    **Antwort:** Offen. In Vorarlberg verlangt die Ausnahme für Freunde „ohne jede Art von Entgelt“ (§ 1 Abs 2 lit a). Ob bloßer Auslagenersatz ein
    Entgelt ist, sagt das Gesetz nicht. -/
theorem frage_freunde_auslagen : ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 3000 3000) false = some .offen := by decide

open AustrianLawLean.VbgBergfG.Geltungsbereich in
/-- **Frage:** Ein gemeinnütziger alpiner Verein führt am 1. Juli 2026 in Vorarlberg seine Mitglieder und verlangt nur die Auslagen, hat aber keine
    Haftpflichtversicherung. Gilt die Ausnahme für Vereine?
    **Antwort:** Nein. In Vorarlberg gilt die Ausnahme für Vereine nur mit Haftpflichtversicherung (§ 1 Abs 2). Auf leicht begehbaren Wegen kann eine
    andere Ausnahme greifen. -/
theorem frage_verein_unversichert :
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true false .ja 1000 1000) false = some .nein := by decide

open AustrianLawLean.VbgBergfG.Ausflugsverkehr in
/-- **Frage:** Ein nach Vorarlberger Maßstäben befähigter Bergführer aus Tirol macht am 2. Juli 2026 einen gelegentlichen Ausflug nach Vorarlberg.
    Muss er ihn vorher beim Bergführerverband anzeigen?
    **Antwort:** Nein. In Vorarlberg verlangt der Wortlaut die Anzeige nur von Führern, die sich auf eine Niederlassung in einem anderen Staat der EU
    stützen (§ 21 Abs 4). -/
theorem frage_gastfuehrer_tirol : fuehrerDarf ⟨2026, 7, 2⟩ (.befaehigt .ja) .ja none = some .ja := by decide

open AustrianLawLean.VbgBergfG.Ausflugsverkehr in
/-- **Frage:** Ein Bergführer mit Niederlassung in einem EU-Staat, der den Beruf regelt, führt am 2. Juli 2026 erstmals einen Ausflug in
    Vorarlberg und hat nichts angezeigt. Darf er das?
    **Antwort:** Nein. In Vorarlberg ist die erstmalige Aufnahme im Vorhinein anzuzeigen (§ 21 Abs 4). Anders ist es, wenn er auch nach Vorarlberger
    Maßstäben befähigt ist; dann braucht er keine Anzeige. -/
theorem frage_gastfuehrer_eu : fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .nein) .ja none = some .nein := by decide

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Ein Wanderführer aus Tirol macht am 2. Juli 2026 erstmals einen gelegentlichen Ausflug nach Vorarlberg und hat
    sich nicht gemeldet. Darf er das?
    **Antwort:** Nein. In Vorarlberg muss er die Tätigkeit vorher dem Bergführerverband melden (§ 23 Abs 5), es sei denn, er
    hat sich schon in einem anderen Bundesland gemeldet und legt das dem Verband vor (§ 23 Abs 7). -/
theorem frage_wanderfuehrer_meldung :
    ausflugZulaessig ⟨2026, 7, 2⟩ ⟨true, true, 0, false, .ja⟩ = some .nein := by decide

open AustrianLawLean.VbgBergfG.Fuehrerpflichten in
/-- **Frage:** Eine Teilnehmerin Ihrer geführten Tour in Vorarlberg ist am 1. Juli 2026 offensichtlich schlecht ausgerüstet. Müssen Sie als
    Bergführer die Führung ablehnen?
    **Antwort:** Ja. In Vorarlberg müssen Sie die Führung solcher Personen ablehnen (§ 13 Abs 1). -/
theorem frage_schlechte_ausruestung : ablehnen ⟨2026, 7, 1⟩ .nein .ja = some .ja := by decide

open AustrianLawLean.VbgBergfG.Fuehrerpflichten in
/-- **Frage:** Ein Gast befolgt am 1. Juli 2026 in Vorarlberg die berechtigten Anordnungen nicht, die Tour wäre aber noch zu verantworten. Muss der
    Bergführer abbrechen?
    **Antwort:** Nein. In Vorarlberg darf der Bergführer dann abbrechen, muss aber nicht (§ 14 Abs 2). -/
theorem frage_abbruch_anordnungen : abbruch ⟨2026, 7, 1⟩ .nein .ja = some .befugnis := by decide

open AustrianLawLean.VbgBergfG.Fuehrerpflichten in
/-- **Frage:** Eine Canyoning-Führerin führt am 1. Juli 2019 in Vorarlberg Touren für ein Unternehmen. Muss sie die Touren persönlich führen?
    **Antwort:** Ja. In Vorarlberg ist die zugesicherte Führung persönlich durchzuführen (§ 13 Abs 3; VwGH Ra 2024/08/0138). Ob ein Dienstverhältnis
    vorliegt, folgt daraus allein nicht. -/
theorem frage_canyoning_arbeitspflicht : gilt ⟨2019, 7, 1⟩ .canyoningfuehrer .persoenlichFuehren = some true := by decide

open AustrianLawLean.VbgBergfG.Strafen in
/-- **Frage:** Ein Bergführer in Vorarlberg lässt sich am 1. Juli 2026 bei der zugesicherten Führung vertreten. Gibt es dafür eine Verwaltungsstrafe
    nach dem Bergführergesetz?
    **Antwort:** Nein. In Vorarlberg ist die persönliche Führung Pflicht (§ 13 Abs 3), der Strafkatalog des § 46 nennt sie aber nicht. -/
theorem frage_vertretung_strafe : strafbar ⟨2026, 7, 1⟩ .fuehrer .p13Abs3 = some .nein := by decide

open AustrianLawLean.VbgBergfG.Strafen in
/-- **Frage:** Kann eine Lehrkraft einer Vorarlberger Bergsteigerschule bestraft werden, wenn sie am 1. Juli 2026 beim Unterrichten nicht vor allem
    für die Sicherheit sorgt?
    **Antwort:** Ja. In Vorarlberg gilt § 14 sinngemäß für den Unterricht (§ 30 Abs 1), und § 46 Abs 1 lit l nennt für Lehrkräfte den ganzen § 14. -/
theorem frage_sicherheit_lehrkraft : strafbar ⟨2026, 7, 1⟩ .lehrkraft .p14Abs1 = some .ja := by decide

open AustrianLawLean.VbgBergfG.SchulBetrieb in
/-- **Frage:** Darf jemand sein Angebot in Vorarlberg am 1. Jänner 2026 ohne Bewilligung „Schule für Wandern“ nennen?
    **Antwort:** Nein. In Vorarlberg ist die Bezeichnung den bewilligten Schulen vorbehalten (§ 27 Abs 6). -/
theorem frage_schule_name : bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ false true .nein = some .nein := by decide

open AustrianLawLean.VbgBergfG.SchulBetrieb in
/-- **Frage:** Zwei Personen haben in Vorarlberg gemeinsam die Bewilligung für eine Bergsteigerschule. Eine verzichtet am 1. Jänner 2026. Bleibt die
    Bewilligung bestehen?
    **Antwort:** Ja. In Vorarlberg geht die Bewilligung auf die übrige Person über (§ 33 Abs 4). -/
theorem frage_uebergang : gehtUeber ⟨2026, 1, 1⟩ [true, false] = some true := by decide

open AustrianLawLean.VbgBergfG.Anerkennung in
/-- **Frage:** Eine Ausbildung aus einem EU-Staat wurde in Vorarlberg am 2. März 2022 unter der Bedingung anerkannt, dass eine Eignungsprüfung
    abgelegt wird. Bis 3. März 2026 ist sie nicht abgelegt. Besteht die Anerkennung noch?
    **Antwort:** Nein. In Vorarlberg erlischt sie, wenn die Prüfung nicht innerhalb von vier Jahren nach der Anerkennung abgelegt wird (§ 11 Abs 4). -/
theorem frage_eignungspruefung_versaeumt :
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2026, 3, 3⟩ .eignungspruefung none = some .nein := by decide +kernel

open AustrianLawLean.VbgBergfG.Verband in
/-- **Frage:** Kann eine Wanderführerin am 1. Jänner 2026 Obfrau des Vorarlberger Bergführerverbandes werden?
    **Antwort:** Nein, als Wanderführerin allein nicht: In Vorarlberg kann nur ein Bergführer zum Obmann gewählt werden (§ 40 Abs 2). Ist sie auch
    Bergführerin, ist sie nicht deshalb ausgeschlossen. -/
theorem frage_obfrau :
    ausschussZulaessig ⟨2026, 1, 1⟩ .wanderfuehrer [.bergfuehrer, .canyoningfuehrer, .sportkletterlehrer, .wanderfuehrer]
      = some false := by decide

open AustrianLawLean.VbgBergfG.Verband in
/-- **Frage:** Ein Mitglied des Vorarlberger Bergführerverbandes beantragt allein, die Wahl der Organe vom 8. Mai 2026 aufzuheben; bei der Wahl
    waren 50 Mitglieder anwesend. Ist der Antrag wirksam?
    **Antwort:** Nein. In Vorarlberg muss ein Zehntel der Anwesenden den Antrag stellen, hier fünf. Von Amts wegen muss die Landesregierung eine
    rechtswidrige Wahl trotzdem aufheben, wenn das Ergebnis dadurch beeinflusst sein konnte. -/
theorem frage_wahlanfechtung : wahlantragWirksam ⟨2026, 5, 8⟩ 1 50 ⟨2026, 5, 9⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.BergsportVorarlbergRest
