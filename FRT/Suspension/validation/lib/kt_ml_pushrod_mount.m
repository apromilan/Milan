function push_link = kt_ml_pushrod_mount(pushrod_mount)
%KT_ML_PUSHROD_MOUNT 'upright' -> 0, 'link1'..'link5' -> 1..5 (csendes).

    pm = lower(strrep(strtrim(char(pushrod_mount)), ' ', ''));
    if strcmp(pm, 'upright')
        push_link = 0;
        return;
    end
    push_link = sscanf(pm, 'link%d');
    if isempty(push_link) || push_link < 1 || push_link > 5
        error('kt:badPushrod', 'PushrodMount csak upright vagy link1...link5 lehet (most: %s)!', pushrod_mount);
    end
end
