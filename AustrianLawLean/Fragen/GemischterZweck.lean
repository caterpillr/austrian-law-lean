import AustrianLawLean.KSchG.GemischterZweck

/-!
# Fragen: Gemischter Zweck (privat und beruflich)

Beispielfragen an das Modul von AP 100. Die Antworten gelten im Modell (siehe Dateikopf des Moduls); die
Zweckanteile sind angenommene Zahlen, die Wertung „ganz untergeordnet“ ist mit 100 Promille nur zur
Illustration gewählt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemischterZweck

/-! ## Kaufe ich als Verbraucher, wenn ich die Sache auch beruflich brauche? -/

open KSchG.GemischterZweck in
/-- **Frage:** Ich bin Versicherungsmakler und kaufe Fertigparkett für drei Räume. Einer davon ist mein
    Arbeitszimmer. Ist der Kauf ein Verbrauchergeschäft im Sinn des § 1 KSchG?
    **Antwort:** Nein, nach dem Gruber-Kriterium, dem der OGH im Fall „Fertigparkett“ (7 Ob 94/14w) folgt,
    ist ein Geschäft nur dann ein Verbrauchergeschäft, wenn der berufliche Zweck eine „ganz untergeordnete
    Rolle“ spielt; ein Drittel der Räume ist das nicht (im Modell: angenommener Anteil 333 Promille, Grenze 100
    Promille; die Flächen sind im Urteil nicht festgestellt). Nach der Überwiegensregel des Erwägungsgrundes 17 der Verbraucherrechte-Richtlinie wäre
    es anders; ob sie für § 1 KSchG gilt, hat der OGH nicht entschieden. -/
theorem fertigparkett_arbeitszimmer :
    einordnung .vernachlaessigbar wertung100 fertigparkett = .gesamtUnternehmer := by
  decide

open KSchG.GemischterZweck in
/-- **Frage:** Ich kaufe eine Kamera für den Urlaub und nehme sie ab und zu zu einem bezahlten Auftrag mit
    (etwa 5 Prozent der Nutzung). Bin ich beim Kauf Verbraucher?
    **Antwort:** Offen, denn die Rechtsprechung kennt zwei Maßstäbe: Nach dem Gruber-Kriterium bleibt der
    berufliche Zweck „ganz untergeordnet“ und der Kauf ein Verbrauchergeschäft, nach dem Satz, ein teils
    privates, teils unternehmerisches Geschäft sei „zur Gänze als Unternehmensgeschäft zu werten“
    (RS0115515), ist es keines. Das Modell zeigt nur, dass beide Maßstäbe bei 50 Promille verschieden
    entscheiden. -/
theorem kamera_zwei_massstaebe :
    einordnung .vernachlaessigbar wertung100 kamera = .gesamtVerbraucher ∧
    einordnung .ausschliesslichkeit wertung100 kamera = .gesamtUnternehmer := by
  decide

open KSchG.GemischterZweck KSchG.Geltungsbereich in
/-- **Frage:** Die Inhaberin eines Küchenstudios kauft für sich privat ein Fahrrad. Ist sie dabei
    Unternehmerin im Sinn des § 1 KSchG?
    **Antwort:** Nein, beim rein privaten Geschäft (0 Promille beruflich) ist sie in jeder der drei
    Lesarten Verbraucherin, denn für sie gehört das Geschäft nicht zum Betrieb ihres Unternehmens; eine
    Einordnung als Unternehmerin droht erst, wenn ein beruflicher Anteil dazukommt. Vorbehalt: Das Modell nimmt den
    Anteil 0 als gegeben; im Streit gilt für eine Unternehmerin § 344 UGB, die Vermutung wird nur widerlegt, wenn das
    Geschäft objektiv privat war und das dem Vertragspartner erkennbar war (RS0062319). -/
theorem fahrrad_privat :
    istUnternehmer (mitZweck kuechenstudio .ausschliesslichkeit wertung100 Zweckanteil.rein) = false ∧
    istUnternehmer (mitZweck kuechenstudio .vernachlaessigbar wertung100 Zweckanteil.rein) = false ∧
    istUnternehmer (mitZweck kuechenstudio .ueberwiegen wertung100 Zweckanteil.rein) = false := by
  decide

open KSchG.GemischterZweck in
/-- **Frage:** Ein Unternehmer kauft etwas, und es ist unklar, ob für den Betrieb oder privat. Gilt das
    Geschäft nach § 344 UGB im Zweifel als zum Betrieb gehörig?
    **Antwort:** Ja, nach § 344 UGB gelten die von einem Unternehmer vorgenommenen Rechtsgeschäfte „im
    Zweifel“ als zum Betrieb seines Unternehmens gehörig; widerlegt ist das nur, wenn das Geschäft objektiv
    privat und das dem Vertragspartner erkennbar war (RS0062319). Im Gerichtsstand nach dem EuGH
    (C-464/01, Rn 50) geht der Zweifel dagegen zugunsten des Verbrauchers aus, wenn kein nicht ganz untergeordneter
    beruflicher Zweck bewiesen ist (Rn 46: den Beweis der Nebensächlichkeit trägt, wer den Verbrauchergerichtsstand
    beansprucht); dieser zweite Teil ist durch den Satz unten nicht bewiesen (`zweifel_gegensaetzlich` im Modul). -/
theorem zweifel_unternehmer :
    vermutung344 true false false = some true ∧ vermutung344 true true true = some false := by
  decide

end AustrianLawLean.Fragen.GemischterZweck
