import AustrianLawLean.Jugendschutz.Allaussagen

/-!
# Fragen: Jugendschutz in den neun Ländern

Beispielfragen an `Jugendschutz/Allaussagen.lean` (Ländervergleich über alle Alter). Die Antworten
gelten im Modell der Querschnitte (siehe deren Köpfe: nicht modelliert sind Promillegrenzen,
Berauschung und Alkoholisierung, Berufsausbildung sowie die Ausnahmen für Verheiratete, Zivildiener und
Bundesheer, ebenso die Aufenthaltsverbote für bestimmte Lokale). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JugendschutzLaender

/-! ## Alkohol, Tabak und Ausgehzeiten nach Bundesland -/

open Grundlagen Jugendschutz in
/-- **Frage:** Meine Tochter ist 15 und feiert zu Hause, in unserer Wohnung, ihren Geburtstag. Darf sie dort
    ein Glas Wein trinken?
    **Antwort:** Es hängt vom Bundesland ab. Im Modell ist es in Wien, Niederösterreich und im
    Burgenland erlaubt, weil deren Gesetze die Verbote auf öffentliche Orte beschränken; in Kärnten,
    Oberösterreich, Salzburg, der Steiermark, Tirol und Vorarlberg ist es auch zu Hause verboten, denn
    die Verbote nennen keinen Ort. Mit 16 wäre es überall erlaubt. Annahmen: Konsum von Wein, kein
    Alkohol im Sinn der Spirituosen, Wohnung ohne Veranstaltung; nicht modelliert sind Promillegrenze
    (Kärnten), Berauschung (Salzburg) und wesentliche Beeinträchtigung (Steiermark). -/
theorem frage_wein_zu_hause (land : Grundlagen.Bundesland) :
    darf land 15 .bierWein .konsumieren Grundlagen.Ort.privat = some (istOstregion land) ∧
    darf land 16 .bierWein .konsumieren Grundlagen.Ort.privat = some true := by
  cases land <;> decide

open Grundlagen Jugendschutz in
/-- **Frage:** Ab wann darf mein Sohn in Österreich auf der Straße Bier kaufen oder trinken, und ab wann
    Schnaps? Gilt das überall gleich?
    **Antwort:** Ja, im Modell der Querschnitte. Dort ist der Erwerb, Besitz und Konsum von Bier und Wein in jedem der neun Länder
    genau ab 16 erlaubt, der von Spirituosen genau ab 18, für jedes Alter. Annahmen: allgemein
    zugänglicher Ort; nicht modelliert sind die 0,5-Promille-Grenze in Kärnten, die 0,5-Vol-%-Schwelle bei Spirituosen
    (Burgenland, Kärnten, Salzburg), das Verbot der Berauschung (Salzburg) und der wesentlichen Beeinträchtigung
    (Steiermark), die Abgabe an offensichtlich Alkoholisierte (Vorarlberg, § 16 Abs 2 lit b) und Ausnahmen in
    der Berufsausbildung; das „Ja“ gilt für die Altersschwelle. -/
theorem frage_bier_schnaps_ueberall (land : Grundlagen.Bundesland) (a : Nat) (h : Handlung) :
    (darf land a .bierWein h Grundlagen.Ort.strasse = some true ↔ 16 ≤ a) ∧
    (darf land a .spirituose h Grundlagen.Ort.strasse = some true ↔ 18 ≤ a) :=
  ⟨(strasse_erlaubt_gdw land a h).1, (strasse_erlaubt_gdw land a h).2.1⟩

open Grundlagen Jugendschutz in
/-- **Frage:** Meine Tochter (15) ist um 2:00 Uhr nachts allein auf dem Heimweg von einer Feier. Ist das in
    ganz Österreich verboten?
    **Antwort:** Nein, nicht ganz. Im Modell ist es in Oberösterreich und der Steiermark verboten und in
    den anderen sieben Ländern erlaubt, **wenn** ein rechtfertigender, triftiger oder wichtiger Grund
    vorliegt. Den Heimweg nennt das Gesetz ausdrücklich nur in Burgenland, Wien und
    Salzburg (dort rechtzeitig angetreten); in Kärnten, Niederösterreich, Tirol und Vorarlberg ist es eine Wertung, ob der
    Heimweg ein triftiger bzw. wichtiger Grund ist (das Modell setzt den Grund als Eingabe). Ohne diesen Grund wäre es im Modell in allen
    neun Ländern verboten (beides beweist der Satz unten, aus `grund_beispiel_gdw` und `ohne_grund_beispiel_nirgends`);
    Begleitung durch die Eltern erlaubt die Ausgehzeit im Modell überall (`eltern_begleitung_ausgehzeit_erlaubt`, nicht Lokalverbote, nicht Veranstaltungen in Tirol und nicht Kino und Theater in Salzburg; Oberösterreich und die Steiermark
    nennen zusätzlich die Ziele des Jugendschutzes bzw. das Kindeswohl; das ist nicht modelliert). Annahmen: Straße,
    keine behördliche Beschränkung; ob die Lesart zu Oberösterreich und zur Steiermark (kein
    allgemeiner Heimweg-Tatbestand) die Rechtsprechung trifft, ist nicht geprüft. -/
theorem frage_heimweg_nachts (land : Grundlagen.Bundesland) :
    (aufenthaltErlaubt land
      { alter := 15, ort := Grundlagen.Ort.strasse, zeit := Grundlagen.Uhrzeit.um 2 0,
        begleitung := none, rechtfertigenderGrund := true, behoerdlichBeschraenkt := false } = some true ↔
      (land ≠ .oberoesterreich ∧ land ≠ .steiermark)) ∧
    aufenthaltErlaubt land
      { alter := 15, ort := Grundlagen.Ort.strasse, zeit := Grundlagen.Uhrzeit.um 2 0,
        begleitung := none, rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false :=
  ⟨grund_beispiel_gdw land, ohne_grund_beispiel_nirgends land⟩

open Grundlagen Jugendschutz in
/-- **Frage:** Wird es für meinen Sohn mit dem Alter in einem Bundesland irgendwann wieder strenger, etwa
    bei Alkohol oder bei der Ausgehzeit?
    **Antwort:** Nein. Im Modell bleibt ein Verhalten, das einem jungen Menschen in einem Land erlaubt
    ist, ihm dort mit jedem höheren Alter erlaubt: beim Konsum (`darf_aelter_nie_strenger`) wie bei den
    Ausgehzeiten (`aufenthalt_aelter_nie_strenger`); der Beweis unten zeigt nur Bier und Wein auf der Straße von 16 auf 17;
    die Allaussage steht in den Sätzen des Moduls, nicht in diesem Beweis. Annahmen: im Modell der neun Querschnitte, sonst
    gleiche Umstände. -/
theorem frage_aelter_strenger (land : Grundlagen.Bundesland) :
    darf land 16 .bierWein .konsumieren Grundlagen.Ort.strasse = some true →
      darf land 17 .bierWein .konsumieren Grundlagen.Ort.strasse = some true :=
  darf_aelter_nie_strenger land (by decide) _ _ _

end AustrianLawLean.Fragen.JugendschutzLaender
