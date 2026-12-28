import AustrianLawLean.BgldLBG.Totenbeschau
import AustrianLawLean.BgldLBG.Ueberfuehrung
import AustrianLawLean.BgldLBG.Anlagen
import AustrianLawLean.OoeLBG.Totenbeschau
import AustrianLawLean.OoeLBG.Pflicht
import AustrianLawLean.OoeLBG.Ueberfuehrung
import AustrianLawLean.OoeLBG.Anlagen

/-!
# Fragen: Todesfall, Obduktion, Überführung und Friedhöfe in Oberösterreich und im Burgenland

Beispielfragen an die Module `Totenbeschau`, `Pflicht`, `Ueberfuehrung` und `Anlagen`. Die Antworten gelten im Modell (siehe
Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungOoeBgldRest

/-- **Frage:** Ein Angehöriger stirbt in Oberösterreich zu Hause, Sie wohnen mit ihm zusammen. Muss dann auch die
Hausverwaltung den Tod melden?
**Antwort:** Nein. Solange Sie als Familienmitglied im Haushalt melden können, trifft die Pflicht Sie. Melden Sie den Tod
unverzüglich beim Totenbeschauer. -/
theorem frage_ooe_todesfall_anzeige :
    AustrianLawLean.OoeLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => true)
      = some (some .angehoerigeImHaushalt) := by
  decide

/-- **Frage:** Eine verstorbene Person in Oberösterreich hat dazu nichts verfügt und hinterlässt nur zwei Kinder. Eines
stimmt einer Obduktion zu, eines nicht. Darf obduziert werden, wenn keine Behörde sie anordnet und die Person nicht in einer
öffentlichen Krankenanstalt gestorben ist?
**Antwort:** Nein. Sind sich Angehörige gleichen Grades nicht einig, gilt die Einwilligung als nicht gegeben. -/
theorem frage_ooe_obduktion :
    AustrianLawLean.OoeLBG.Totenbeschau.privateObduktion ⟨2026, 3, 1⟩ false .nichts [⟨.nachkomme 1, true⟩, ⟨.nachkomme 1, false⟩]
      = some .nein := by
  decide

/-- **Frage:** Ein Angehöriger ist in Oberösterreich vor mehr als einem Tag zu Hause gestorben und die Totenbeschau ist
gemacht. Darf er ohne Zustimmung der Totenbeschau weiter zu Hause aufgebahrt bleiben?
**Antwort:** Nein. Ohne Zustimmung geht das nur bis 24 Stunden nach dem Tod. Wird die Zustimmung versagt, können Sie die
Entscheidung der Bürgermeisterin oder des Bürgermeisters verlangen. Für eine von einer anerkannten Kirche vorgeschriebene
Aufbahrung gelten eigene Regeln. -/
theorem frage_ooe_aufbahrung :
    AustrianLawLean.OoeLBG.Pflicht.aufbahrungZulaessig ⟨2026, 3, 1⟩ .sterbehaus 25 true false false .nein = some .nein ∧
    AustrianLawLean.OoeLBG.Pflicht.aufbahrungZulaessig ⟨2026, 3, 1⟩ .sterbehaus 24 true false false .nein = some .ja := by
  decide

/-- **Frage:** Muss die Gemeinde in Oberösterreich die Bestattung selbst zahlen, wenn sie dafür sorgt, weil sich die
Angehörigen nicht rechtzeitig kümmern?
**Antwort:** Nein. Sie kann das Geld von den Angehörigen verlangen, die für die Bestattung sorgen müssen. Mehrere haften
gemeinsam für den ganzen Betrag. -/
theorem frage_ooe_rueckgriff :
    AustrianLawLean.OoeLBG.Pflicht.rueckgriff ⟨2026, 3, 1⟩ true 2 false = some .aufforderung ∧
    AustrianLawLean.OoeLBG.Pflicht.solidarisch ⟨2026, 3, 1⟩ 2 = some true := by
  decide

/-- **Frage:** Brauchen Sie in Oberösterreich eine Bewilligung, um eine Urne an einen anderen Ort zu bringen?
**Antwort:** Nein, für den Transport nicht. War die Urne schon beigesetzt, muss sie wieder auf einem Friedhof oder in einer
Urnenstätte beigesetzt werden. Woanders geht das nur mit Bewilligung der Gemeinde. -/
theorem frage_ooe_urne :
    AustrianLawLean.OoeLBG.Ueberfuehrung.bewilligungNoetig ⟨2026, 3, 1⟩ .urne true true = some .nein := by
  decide

/-- **Frage:** Eine gerade verstorbene Person soll in Oberösterreich in eine andere Gemeinde gebracht werden. Braucht das
immer eine Bewilligung?
**Antwort:** Nein. Nötig ist sie nur, wenn im Totenbeschauschein gesundheitliche Bedenken dagegen stehen. Die Überführung darf
nur ein Bestattungsunternehmen machen. -/
theorem frage_ooe_ueberfuehrung :
    AustrianLawLean.OoeLBG.Ueberfuehrung.bewilligungNoetig ⟨2026, 3, 1⟩ .leiche true false = some .nein ∧
    AustrianLawLean.OoeLBG.Ueberfuehrung.bewilligungNoetig ⟨2026, 3, 1⟩ .leiche true true = some .ja := by
  decide

/-- **Frage:** Darf ein Gemeindefriedhof in Oberösterreich die Bestattung eines Menschen ablehnen, der aus dem Gebiet
kommt, für das der Friedhof bestimmt ist?
**Antwort:** Nein, außer gesetzliche Vorschriften stehen der Bestattung entgegen. -/
theorem frage_ooe_friedhof_aufnahme :
    AustrianLawLean.OoeLBG.Anlagen.verweigerungUnzulaessig ⟨2026, 3, 1⟩ .kommunal true false = some (some true) := by
  decide

/-- **Frage:** Ein privates Krematorium in Oberösterreich bekommt einen neuen Eigentümer. Muss die Behörde ausdrücklich
zustimmen, damit es weitergeführt werden darf?
**Antwort:** Nein. Der Wechsel ist anzuzeigen. Erlässt die Behörde nicht binnen drei Monaten ab der Anzeige einen anderslautenden
Bescheid, gilt die Weiterführung als genehmigt. -/
theorem frage_ooe_eigentuemerwechsel :
    AustrianLawLean.OoeLBG.Anlagen.weiterfuehrungGenehmigt ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ none = some .ja := by
  decide +kernel

/-- **Frage:** Darf im Burgenland ein Elternteil für den Abschied aufbereitet werden (Thanatopraxie), wenn er dazu nichts
erklärt hat und die nahen Angehörigen einverstanden sind?
**Antwort:** Ja, eine Bewilligung der Behörde braucht es dafür nicht. Die Totenbeschau muss gemacht sein, und die nahen
Angehörigen müssen den Auftrag geben. Es braucht einen befugten Betrieb und geeignete Räume. Besteht Verdacht auf einen
nicht natürlichen Tod, muss zuerst alles unverändert bleiben. -/
theorem frage_bgld_thanatopraxie :
    AustrianLawLean.BgldLBG.Totenbeschau.thanatopraxieZulaessig ⟨2026, 3, 1⟩ true true true true .keiner .ja = some .ja := by
  decide

/-- **Frage:** Darf im Burgenland eine Leiche schon überführt werden, bevor der Totenbeschaubefund da ist?
**Antwort:** Nein. Nur wenn ein Arzt den Tod festgestellt hat, darf in notwendigen Fällen schon vorher abtransportiert werden.
Ob es für die Überführung zu einer angeordneten Obduktion eine Ausnahme gibt, ist offen. -/
theorem frage_bgld_ueberfuehrung :
    AustrianLawLean.BgldLBG.Ueberfuehrung.ueberfuehrungZulaessig ⟨2026, 3, 1⟩ true false false = some .nein := by
  decide

/-- **Frage:** Darf im Burgenland ein tot geborenes Kind im Sarg der Mutter beerdigt werden, wenn auch sie gestorben ist?
**Antwort:** Ja. Sonst bekommt jede Leiche einen eigenen Sarg. -/
theorem frage_bgld_sarg :
    AustrianLawLean.BgldLBG.Ueberfuehrung.fremderSargZulaessig ⟨2026, 3, 1⟩ true true = some true := by
  decide

/-- **Frage:** Im Burgenland wird eine Person tot gefunden, die in Wien wohnte und niemanden hat, der sie bestatten muss.
Muss dann die Fundgemeinde sie bestatten?
**Antwort:** Offen. Das Gesetz nennt die Fundgemeinde nur, wenn sich auch kein anderer Hauptwohnsitz in Österreich feststellen
lässt. Für diesen Fall nennt es keine Gemeinde. -/
theorem frage_bgld_wohnsitz :
    AustrianLawLean.BgldLBG.Ueberfuehrung.besorgung ⟨2026, 3, 1⟩ false false
      (.anderswoInOesterreich : AustrianLawLean.BgldLBG.Ueberfuehrung.Wohnsitz String) "Jennersdorf" = some .nichtGeregelt := by
  decide

/-- **Frage:** Darf das Grundstück eines aufgelassenen Friedhofs im Burgenland schon zwanzig Jahre nach der letzten
Bestattung anders genutzt werden?
**Antwort:** Nein. Frühestens geht das dreißig Jahre nach der letzten Bestattung. -/
theorem frage_bgld_auflassung :
    AustrianLawLean.BgldLBG.Grab.freigabeFristGewahrt ⟨2045, 6, 1⟩ ⟨2025, 6, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Darf ein kirchlicher Friedhof im Burgenland Ihre Sargbestattung in einem Familiengrab ablehnen, nur weil Sie
nicht der Kirche angehören?
**Antwort:** Nein. Die Friedhofsordnung muss die Beerdigung in einem Familiengrab auch für Nichtangehörige zulassen. -/
theorem frage_bgld_familiengrab :
    AustrianLawLean.BgldLBG.Anlagen.fremdeZuzulassen ⟨2026, 3, 1⟩ true true true = some .ja := by
  decide

/-- **Frage:** Ein Steinmetz arbeitet in Ihrem Auftrag im Burgenland am Grab und meldet sich nicht bei der
Friedhofsverwaltung an. Sie haben das weder verlangt noch gewusst. Machen Sie sich strafbar?
**Antwort:** Nein. Das Verbot trifft die Person, die die gewerblichen Arbeiten ausführt, sagt das Landesverwaltungsgericht
Burgenland. Wer die fehlende Anmeldung vorsätzlich veranlasst oder erleichtert, ist nach dem Verwaltungsstrafgesetz auch
strafbar; dazu sagt das Erkenntnis nichts. -/
theorem frage_bgld_steinmetz :
    AustrianLawLean.BgldLBG.Anlagen.grabarbeitStrafbar ⟨2026, 3, 1⟩ false false false = some false := by
  decide

end AustrianLawLean.Fragen.BestattungOoeBgldRest
