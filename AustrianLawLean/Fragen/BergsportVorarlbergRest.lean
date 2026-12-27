import AustrianLawLean.VbgBergfG.Geltungsbereich
import AustrianLawLean.VbgBergfG.Ausflugsverkehr
import AustrianLawLean.VbgBergfG.Fuehrerpflichten
import AustrianLawLean.VbgBergfG.Strafen
import AustrianLawLean.VbgBergfG.SchulBetrieb
import AustrianLawLean.VbgBergfG.Anerkennung
import AustrianLawLean.VbgBergfG.Verband

/-!
# Fragen: Bergsteigen in Vorarlberg (Ausnahmen, Gastführer, Pflichten, Schulen, Verband)

Beispielfragen an die Module des Vorarlberger Bergführergesetzes. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den
dort genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BergsportVorarlbergRest

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.VbgBergfG.Geltungsbereich in
/-- **Frage:** In Vorarlberg führe ich am 1. Juli 2026 gelegentlich Freunde auf eine Bergtour und verlange dafür gar nichts. Fällt
    das unter das Bergführergesetz?
    **Antwort:** Nein, im Modell ist das nach § 1 Abs 2 lit a ausgenommen, wenn es wirklich gelegentlich im Freundeskreis geschieht. -/
theorem frage_freunde_umsonst : ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 0 0) false = some .ja := by decide

open AustrianLawLean.VbgBergfG.Geltungsbereich in
/-- **Frage:** Und wenn mir die Freunde nur die Fahrtkosten ersetzen?
    **Antwort:** Offen. lit a verlangt „ohne jede Art von Entgelt“; ob Auslagenersatz ein Entgelt ist, sagt der Text nicht. -/
theorem frage_freunde_auslagen : ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 3000 3000) false = some .offen := by decide

open AustrianLawLean.VbgBergfG.Geltungsbereich in
/-- **Frage:** Ein gemeinnütziger Alpenverein in Vorarlberg führt am 1. Juli 2026 Mitglieder, verlangt nur die Auslagen, hat aber
    keine Haftpflichtversicherung. Gilt die Ausnahme?
    **Antwort:** Nein. Die Ausnahmen nach lit e bis i gelten nur mit Haftpflichtversicherung. -/
theorem frage_verein_unversichert :
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true false .ja 1000 1000) false = some .nein := by decide

open AustrianLawLean.VbgBergfG.Ausflugsverkehr in
/-- **Frage:** Ein nach den Vorarlberger Maßstäben befähigter Bergführer aus Tirol macht am 2. Juli 2026 einen gelegentlichen Ausflug nach
    Vorarlberg. Muss er ihn vorher beim Bergführerverband anzeigen?
    **Antwort:** Nein, nach dem Wortlaut nicht: Die Anzeige nach § 21 Abs 4 trifft nur die Fälle lit b und c (Unionsqualifikation). -/
theorem frage_gastfuehrer_tirol : fuehrerDarf ⟨2026, 7, 2⟩ (.befaehigt .ja) .ja none = some .ja := by decide

open AustrianLawLean.VbgBergfG.Ausflugsverkehr in
/-- **Frage:** Ein Bergführer mit Niederlassung in einem EU-Staat mit geregeltem Beruf führt am 2. Juli 2026 erstmals einen Ausflug in
    Vorarlberg, hat aber nichts angezeigt. Darf er?
    **Antwort:** Nein. Nach § 21 Abs 4 ist die erstmalige Aufnahme im Vorhinein anzuzeigen. -/
theorem frage_gastfuehrer_eu : fuehrerDarf ⟨2026, 7, 2⟩ (.reglementiert true .nein) .ja none = some .nein := by decide

open AustrianLawLean.VbgBergfG.Fuehrerpflichten in
/-- **Frage:** Am 1. Juli 2026 ist eine Teilnehmerin meiner geführten Tour offensichtlich schlecht ausgerüstet. Muss ich als
    Bergführer die Führung ablehnen?
    **Antwort:** Ja (§ 13 Abs 1). -/
theorem frage_schlechte_ausruestung : ablehnen ⟨2026, 7, 1⟩ .nein .ja = some .ja := by decide

open AustrianLawLean.VbgBergfG.Fuehrerpflichten in
/-- **Frage:** Ein Gast befolgt am 1. Juli 2026 meine berechtigten Anordnungen nicht, die Tour wäre aber noch zu verantworten. Muss ich
    abbrechen?
    **Antwort:** Nein, ich kann abbrechen (§ 14 Abs 2 Satz 2), muss aber nicht. -/
theorem frage_abbruch_anordnungen : abbruch ⟨2026, 7, 1⟩ .nein .ja = some .befugnis := by decide

open AustrianLawLean.VbgBergfG.Fuehrerpflichten in
/-- **Frage:** Ich führe als Canyoning-Führerin am 1. Juli 2019 Touren für ein Vorarlberger Unternehmen. Habe ich eine persönliche
    Arbeitspflicht?
    **Antwort:** Ja: Die Touren sind persönlich durchzuführen (§ 13 Abs 3; VwGH Ra 2024/08/0138). Ob darüber hinaus ein
    Dienstverhältnis vorliegt, sagt das Modell nicht. -/
theorem frage_canyoning_arbeitspflicht : persoenlicheArbeitspflicht ⟨2019, 7, 1⟩ .canyoningfuehrer = some true := by decide

open AustrianLawLean.VbgBergfG.Strafen in
/-- **Frage:** Ich bin Bergführer und lasse mich am 1. Juli 2026 bei der zugesicherten Führung durch jemand anderen vertreten. Droht
    mir dafür die Strafe des § 46?
    **Antwort:** Nein, im Modell nicht: § 13 Abs 3 verlangt die persönliche Führung, § 46 nennt die Bestimmung aber nicht. Die Pflicht
    besteht trotzdem. -/
theorem frage_vertretung_strafe : strafbar ⟨2026, 7, 1⟩ .fuehrer .p13Abs3 = some .nein := by decide

open AustrianLawLean.VbgBergfG.Strafen in
/-- **Frage:** Kann eine Lehrkraft einer Vorarlberger Bergsteigerschule bestraft werden, wenn sie am 1. Juli 2026 nicht vor allem für die
    Sicherheit sorgt (§ 14 Abs 1)?
    **Antwort:** Ja, § 46 Abs 1 lit l nennt den ganzen § 14, anders als bei den Führern (lit d bis f). -/
theorem frage_sicherheit_lehrkraft : strafbar ⟨2026, 7, 1⟩ .lehrkraft .p14Abs1 = some .ja := by decide

open AustrianLawLean.VbgBergfG.SchulBetrieb in
/-- **Frage:** Darf ich mein Angebot am 1. Jänner 2026 ohne Bewilligung „Schule für Wandern“ nennen?
    **Antwort:** Nein. Die Bezeichnung ist den bewilligten Schulen vorbehalten (§ 27 Abs 6). -/
theorem frage_schule_name : bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ false true .nein = some .nein := by decide

open AustrianLawLean.VbgBergfG.SchulBetrieb in
/-- **Frage:** Zwei Personen haben gemeinsam die Bewilligung für eine Schule. Eine verzichtet am 1. Jänner 2026. Bleibt die Bewilligung
    bestehen?
    **Antwort:** Ja, sie geht auf die übrige Person über (§ 33 Abs 4). -/
theorem frage_uebergang : gehtUeber ⟨2026, 1, 1⟩ [true, false] = some true := by decide

open AustrianLawLean.VbgBergfG.Anerkennung in
/-- **Frage:** Meine Ausbildung aus einem EU-Staat wurde am 2. März 2022 mit der Auflage einer Eignungsprüfung anerkannt; ich habe sie bis
    3. März 2026 nicht abgelegt. Besteht die Anerkennung noch (Vorarlberg)?
    **Antwort:** Nein, sie ist erloschen: Die vier Jahre des § 11 Abs 4 sind abgelaufen. -/
theorem frage_eignungspruefung_versaeumt :
    anerkennungBesteht ⟨2022, 3, 2⟩ ⟨2026, 3, 3⟩ .eignungspruefung none = some .nein := by decide +kernel

open AustrianLawLean.VbgBergfG.Verband in
/-- **Frage:** Kann eine Wanderführerin am 1. Jänner 2026 Obfrau des Vorarlberger Bergführerverbandes werden?
    **Antwort:** Nein. Zum Obmann kann nur ein Bergführer gewählt werden (§ 40 Abs 2). -/
theorem frage_obfrau :
    ausschussZulaessig ⟨2026, 1, 1⟩ .wanderfuehrer [.bergfuehrer, .canyoningfuehrer, .sportkletterlehrer, .wanderfuehrer]
      = some false := by decide

open AustrianLawLean.VbgBergfG.Verband in
/-- **Frage:** Ein Mitglied beantragt allein, die Wahl der Verbandsorgane vom 8. Mai 2026 aufzuheben; bei der Wahl waren 50 Mitglieder
    anwesend. Ist der Antrag wirksam?
    **Antwort:** Nein, er braucht ein Zehntel der Anwesenden (hier 5). Ist die Wahl rechtswidrig und könnte das das Ergebnis beeinflusst
    haben, muss die Landesregierung sie dennoch von Amts wegen aufheben. -/
theorem frage_wahlanfechtung : wahlantragWirksam ⟨2026, 5, 8⟩ 1 50 ⟨2026, 5, 9⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.BergsportVorarlbergRest
