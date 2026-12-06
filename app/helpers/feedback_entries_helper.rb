# Textos de las entradas (GL-06). «Lista» no significa compartida (RN-2):
# una entrada propia dice «solo vos» hasta que se comparte; desde GL-19
# (P-84), una propia compartida dice «Lista · compartida con N» y una
# recibida, «Compartida por <Autor> · solo lectura». Ningún texto dice
# «Publicar».
module FeedbackEntriesHelper
  STATUS_LABELS = {
    "draft" => "Borrador · solo vos",
    "ready" => "Lista · solo vos"
  }.freeze

  NOT_SET = "Sin indicar".freeze

  # `share_counts` trae las comparticiones abiertas de las entradas propias
  # ya contadas (la ficha las cuenta de una vez); sin él, se cuentan acá.
  def entry_status_label(entry, share_counts: nil)
    return "Compartida por #{entry.author.name} · solo lectura" unless entry.author_id == Current.user&.id
    return STATUS_LABELS.fetch("draft") if entry.draft?

    count = share_counts ? share_counts.fetch(entry.id, 0) : entry.shares.open_for_author.count
    count.positive? ? "Lista · compartida con #{count}" : STATUS_LABELS.fetch("ready")
  end

  # En la cronología de la ficha (GL-07, P-10), el borrador avisa además que
  # no cuenta en el resumen.
  def timeline_status_label(entry, share_counts: nil)
    entry.draft? ? "#{STATUS_LABELS.fetch("draft")} · fuera del resumen" : entry_status_label(entry, share_counts:)
  end

  def entry_date(date)
    date&.strftime("%d/%m/%Y")
  end

  def entry_value(value)
    value.presence || NOT_SET
  end

  # Errores de un campo, junto al campo.
  def entry_field_errors(entry, attribute)
    messages = entry.errors.messages_for(attribute)
    return if messages.empty?

    tag.p(messages.to_sentence, class: "field-error", id: "#{attribute}-error")
  end

  # Resumen de errores, arriba del formulario o del detalle.
  def entry_error_summary(entry)
    return if entry.errors.empty?

    tag.div(class: "error-summary", role: "alert") do
      tag.ul { safe_join(entry.errors.map(&:message).uniq.map { |message| tag.li(message) }) }
    end
  end
end
