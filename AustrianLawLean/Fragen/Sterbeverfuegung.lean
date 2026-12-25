import AustrianLawLean.StVfG.Errichtung
import AustrianLawLean.StVfG.Wirksamkeit
import AustrianLawLean.StVfG.Praeparat
import AustrianLawLean.StVfG.Aufbewahrung
import AustrianLawLean.StVfG.Dokumentation
import AustrianLawLean.StVfG.Verbote

/-!
# Fragen: Gültigkeit einer Sterbeverfügung

Beispielfragen an die Module `StVfG.Errichtung`, `StVfG.Wirksamkeit`, `StVfG.Praeparat`, `StVfG.Aufbewahrung`,
`StVfG.Dokumentation` und `StVfG.Verbote` (Sterbeverfügungsgesetz). Die Antworten gelten nur im
Modell (siehe Dateikopf der Module) und betreffen allein Fristen und förmliche Voraussetzungen; die Wertungen des § 6 StVfG
(Entscheidungsfähigkeit, freier Entschluss, Krankheit) sind als gegeben angenommen. Keine Rechtsauskunft. Siehe README.

**Ärztliche Aufklärung und Hilfsangebote.** Das Gesetz selbst verlangt vor jeder Errichtung eine Aufklärung durch zwei ärztliche
Personen (§ 7 Abs 1 StVfG). § 7 Abs 2 StVfG: „Die Aufklärung hat zumindest folgende Inhalte zu umfassen:“, darunter in Z 4
„einen Hinweis auf konkrete Angebote für ein psychotherapeutisches Gespräch sowie für suizidpräventive Beratung“.

Wer in einer Krise ist oder an Suizid denkt, erreicht die Telefonseelsorge unter **142**, kostenlos und rund um die Uhr.
-/

namespace AustrianLawLean.Fragen.Sterbeverfuegung

/-! ## Hinweis
Vor jeder Sterbeverfügung steht nach dem Gesetz eine Aufklärung durch zwei ärztliche Personen (§ 7 Abs 1 StVfG), zu deren
Inhalt nach § 7 Abs 2 Z 4 „einen Hinweis auf konkrete Angebote für ein psychotherapeutisches Gespräch sowie für
suizidpräventive Beratung“ gehört. Wer in einer Krise ist oder an Suizid denkt, erreicht die Telefonseelsorge unter **142**,
kostenlos und rund um die Uhr. -/

open StVfG StVfG.Errichtung StVfG.Wirksamkeit
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Die erste ärztliche Aufklärung war am Montag, 2. November 2026, die zweite am 9. November; eine terminale Phase ist
    nicht bestätigt. Kann eine Sterbeverfügung schon am 24. Jänner 2027 errichtet werden? **Antwort:** Nein, die Wartefrist von
    zwölf Wochen (§ 8 Abs 1 StVfG) läuft an diesem Tag noch. Nach der einen Lesart ist die Errichtung ab 25. Jänner 2027 zulässig,
    nach der anderen ab 26. Jänner. Angenommen ist, dass alle übrigen Voraussetzungen vorliegen. -/
theorem frage_wartefrist_zwoelf_wochen :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 25⟩) = .zulaessigImModell ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 25⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 26⟩) = .zulaessigImModell := by
  decide +kernel

/-- **Frage:** Ist eine am 5. Jänner 2026 errichtete, nicht erneuerte und nicht widerrufene Sterbeverfügung am 6. Jänner 2027 noch
    wirksam? **Antwort:** Nein, sie verliert ihre Wirksamkeit nach Ablauf eines Jahres (§ 10 Abs 2 StVfG); bis 5. Jänner 2027 ist
    sie wirksam. Erneuert werden kann sie innerhalb von fünf Jahren ab der Errichtung mit einer ärztlichen Bestätigung, die nicht
    älter als ein Jahr ist (§ 8a Abs 1). -/
theorem frage_ablauf_nach_einem_jahr :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 5⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 6⟩ = .nein ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ ⟨2027, 1, 6⟩ false = .fristgerecht := by
  decide +kernel

/-- **Frage:** Eine Sterbeverfügung vom 5. Jänner 2026 wird schon am 22. Dezember 2026 erneuert. Gilt die Erneuerung ein volles Jahr
    ab dem 6. Jänner 2027? **Antwort:** Nein, nach § 10 Abs 2 StVfG und den Materialien zählt das Jahr ab dem Tag der Erneuerung: Sie
    reicht bis zum Ablauf des 22. Dezember 2027. Nach § 8a Abs 2 gilt sie erst mit Ablauf der bisherigen Verfügung (diesen
    Beginn prüft das Modell nicht eigens). Angenommen ist eine Erneuerung vor einer dokumentierenden Person mit einer Bestätigung
    vom 1. Dezember 2026 und kein Widerruf. -/
theorem frage_fruehe_erneuerung :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 6⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 12, 22⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 12, 23⟩ = .nein := by
  decide +kernel

/-- **Frage:** Bleibt diese am 22. Dezember 2026 erneuerte Sterbeverfügung beim Übergang von der alten zur neuen Geltungsdauer ohne
    Lücke wirksam? **Antwort:** Ja, sie ist am 5. Jänner 2027 noch nach der Errichtung und am 6. Jänner 2027 nach der Erneuerung
    wirksam. Angenommen ist dieselbe Erneuerung wie oben und kein Widerruf. -/
theorem frage_lueckenlos :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 5⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 6⟩ = .ja := by
  decide +kernel

/-- **Frage:** Kann eine am 5. Jänner 2026 errichtete Sterbeverfügung noch am 7. Jänner 2031 erneuert werden? **Antwort:** Offen.
    Die fünf Jahre (§ 8a Abs 1 StVfG) enden rechnerisch am Sonntag, 5. Jänner 2031; der 6. Jänner ist ein Feiertag. Ob das Ende auf
    den nächsten Werktag rückt, sagt das StVfG nicht; das Beispiel der Materialien nennt den 6. Jänner 2031 als ersten Tag ohne
    Erneuerung, ohne auf die freien Tage einzugehen. Angenommen ist eine höchstens ein Jahr alte Bestätigung. -/
theorem frage_fuenf_jahre_freier_tag :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 7⟩ ⟨2030, 12, 1⟩ false = .fristendeOffen := by
  decide +kernel

/-- **Frage:** Ist eine am 15. Juli 2025 errichtete, nicht widerrufene und nicht erneuerte Sterbeverfügung am 1. August 2026
    wirksam? **Antwort:** Nein. Seit der Novelle 2026 (im Modell ab 30. Juli 2026) gilt wieder ein Jahr ab der Errichtung, nach § 14
    Abs 2 StVfG auch für ältere Verfügungen; dieses Jahr war am 15. Juli 2026 abgelaufen. Bis zum 15. Juli 2026 war sie
    wirksam. -/
theorem frage_altverfuegung :
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 7, 15⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 8, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** War eine am 1. Juni 2025 errichtete, nicht widerrufene und nicht erneuerte Sterbeverfügung am 15. Juni 2026 wirksam?
    **Antwort:** Offen. Sicher ist nur, dass sie bis zum 1. Juni 2026 wirksam war. Danach galt § 10 Abs 2 bis 29. Juli 2026 ohne
    Jahresfrist; ob sie für diese Verfügung schon wirkte, hängt nach Art 140 Abs 7 B-VG davon ab, ob die Errichtung oder der Ablauf
    des Jahres als maßgeblicher Vorgang gilt. -/
theorem frage_fenster_offen :
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 6, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 6, 15⟩ = .offen := by
  decide +kernel

/-! ## Präparat, Aufbewahrung, Form und Verbote -/

/-- **Frage:** Darf die Apotheke am 1. März 2027 ein zweites Präparat ausfolgen, wenn das erste nicht zurückgegeben wird und auf
    der Sterbeverfügung kein Vermerk steht? **Antwort:** Nein (§ 11 Abs 3 StVfG). Mit gleichzeitiger Rückgabe oder mit dem Vermerk
    nach § 8 Abs 4 StVfG steht dem im Modell nichts entgegen. -/
theorem frage_zweites_praeparat :
    Praeparat.pruefe { Praeparat.muster with schonAbgegeben := true }
      = .unzulaessig [.zweiteAbgabeOhneRueckgabeOderVermerk] ∧
    Praeparat.pruefe { Praeparat.muster with schonAbgegeben := true, vermerk := true } = .keinMangelImModell := by
  decide +kernel

/-- **Frage:** Bekommt die sterbewillige Person nach einem Diebstahl des Präparats den Vermerk, dass neuerlich eines ausgefolgt
    werden darf? **Antwort:** Ja, wenn sie das vor der dokumentierenden Person bei gültiger Verfügung verlangt und an ihrer
    Zuverlässigkeit kein Zweifel besteht (§ 8 Abs 4 StVfG). -/
theorem frage_vermerk_nach_diebstahl :
    Praeparat.vermerkPruefen ⟨2027, 1, 1⟩ .diebstahl true false .ja .nein = .zuErteilenUndZuMelden := by decide +kernel

/-- **Frage:** Muss die Notarin die Abschrift einer am 5. Oktober 2026 errichteten, nie erneuerten Sterbeverfügung am
    6. Oktober 2036 vernichten? **Antwort:** Ja, zehn Jahre nach der Errichtung (§ 10 Abs 3 StVfG), wenn keine längere
    Aufbewahrung verfügt wurde; die Verfügung ist dann längst nicht mehr wirksam. -/
theorem frage_abschrift_vernichten :
    Aufbewahrung.pflicht Aufbewahrung.muster ⟨2036, 10, 6⟩ = .zuVernichten := by decide +kernel

/-- **Frage:** Eine Sterbeverfügung wird am 7. Jänner 2027 widerrufen, das Original ist nicht nachweislich vernichtet. Ein Präparat
    wurde nicht bezogen. Muss die
    Abschrift schon am Tag darauf auf Wunsch vernichtet werden? **Antwort:** Offen. § 10 Abs 4 Z 2 StVfG verlangt die nachweisliche
    Vernichtung des Originals oder den Ablauf der Wirksamkeit; ob ein Widerruf ein Ablauf ist, sagt der Text nicht. -/
theorem frage_abschrift_nach_widerruf :
    Aufbewahrung.aufWunsch true ⟨⟨2026, 10, 5⟩, [], some ⟨2027, 1, 7⟩⟩ ⟨2027, 1, 8⟩ false false false = .offen := by
  decide +kernel

/-- **Frage:** Darf der Sohn der sterbewilligen Person die Hilfe leisten, wenn er selbst die ärztliche Aufklärung als Arzt
    geleistet hat? **Antwort:** Nein, die Hilfe leistende Person darf nicht die aufklärende sein (§ 6 Abs 4 StVfG). -/
theorem frage_hilfsperson_aufklaerend :
    Dokumentation.hilfspersonZulaessig ⟨2027, 1, 1⟩ true true .ja [.aufklaerend] = some .nein := by decide +kernel

/-- **Frage:** Kann ich gegen eine Apotheke klagen, die vertraglich versprochen hat, das Präparat abzugeben, und es dann doch
    verweigert? **Antwort:** Nein, niemand ist zur Hilfeleistung verpflichtet, und ein solches Versprechen kann nicht gerichtlich
    geltend gemacht werden (§ 2 Abs 1 StVfG). -/
theorem frage_apotheke_klage :
    Dokumentation.versprechenEinklagbar (some .hilfeleistung) = some false := rfl

/-- **Frage:** Darf ein Verein 2027 sachlich mitteilen, dass er bereit ist, bei der Durchführung zu helfen, ohne etwas
    anzupreisen? **Antwort:** Ja, nach der Lesart des Modells: Seit 31. Dezember 2024 verbietet § 12 Abs 1 StVfG nach dem VfGH (G
    229/2023) nur noch das Anpreisen. Das Verbot wirtschaftlicher Vorteile (§ 12 Abs 3) bleibt daneben. -/
theorem frage_sachlicher_hinweis :
    Verbote.werbung ⟨2027, 1, 1⟩ .sachlichAnbietenOderAnkuendigen = .nichtErfasst := by decide +kernel

/-- **Frage:** Darf ich für die Hilfeleistung mehr verlangen, als ich an Kosten nachweisen kann, etwa 100 Euro zu 80 Euro
    Aufwand? **Antwort:** Nein (§ 12 Abs 3 StVfG); bis zum nachgewiesenen Aufwand ist der Ersatz zulässig. -/
theorem frage_entgelt_fuer_hilfe :
    Verbote.vorteilsVerbot ⟨2027, 1, 1⟩ 10000 8000 true = .verboten ∧
    Verbote.vorteilsVerbot ⟨2027, 1, 1⟩ 8000 8000 true = .nichtErfasst := by decide +kernel

/-- **Frage:** Ist schon der Versuch, für die Hilfeleistung Geld über den Aufwand zu verlangen, eine Verwaltungsübertretung?
    **Antwort:** Nein, der Versuch ist nach § 13 StVfG nur beim Werbeverbot strafbar. Ob eine vollendete oder versuchte Tat
    gerichtlich strafbar ist, prüft das Modell nicht selbst. -/
theorem frage_versuch_vorteil :
    Verbote.strafe ⟨2027, 1, 1⟩ .wirtschaftlicheVorteile true .nein .nein = .versuchNichtStrafbar := by decide +kernel

end AustrianLawLean.Fragen.Sterbeverfuegung
