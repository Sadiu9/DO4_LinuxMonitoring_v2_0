deleteByDate() {
    echo "Введите начальную дату и время (YYYY-MM-DD HH:MM):"
    read start
    echo "Введите конечную дату и время (YYYY-MM-DD HH:MM):"
    read end

    # Валидация даты
    if ! date -d "$start" >/dev/null 2>&1 || ! date -d "$end" >/dev/null 2>&1; then
        echo "Неверный формат." >&2
        return 1
    fi

    echo "Поиск файлов в интервале $start – $end"
    # Собираем список без исключений
    local files=()
    while IFS= read -r -d '' file; do
        files+=("$file")
    done < <(find / -type f -newermt "$start" ! -newermt "$end" -print0 2>/dev/null)

    if [[ ${#files[@]} -eq 0 ]]; then
        echo "Файлы не найдены."
        return 0
    fi

    echo "Найдено ${#files[@]} файлов:"
    printf '%s\n' "${files[@]}"
    echo
    echo "Это опасно! Введите 'yes' для подтверждения удаления:"
    read confirmation
    if [[ "$confirmation" != "yes" ]]; then
        echo "Отмена."
        return 0
    fi

    # Финальное удаление
    for f in "${files[@]}"; do
        rm -f "$f"
        echo "Удалён: $f"
    done
    echo "Удаление завершено."
}
